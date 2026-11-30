param(
    [Parameter(Mandatory = $true)][string]$SourceJar,
    [Parameter(Mandatory = $true)][string]$OutputJar
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Runtime-Libraries.ps1')
Add-Type -AssemblyName System.IO.Compression.FileSystem
$sourcePath = (Resolve-Path -LiteralPath $SourceJar).Path
$outputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputJar)
if ($sourcePath -ieq $outputPath) { throw 'Choose a separate output path for the lightweight JAR.' }
$outputFolder = Split-Path -Parent $outputPath
New-Item -ItemType Directory -Path $outputFolder -Force | Out-Null
$staging = $outputPath + '.' + [guid]::NewGuid().ToString('N') + '.tmp'
$utf8 = [Text.UTF8Encoding]::new($false)
$prefix = 'BOOT-INF/lib/'

function Read-EntryText($Entry) {
    $reader = [IO.StreamReader]::new($Entry.Open())
    try { return $reader.ReadToEnd() } finally { $reader.Dispose() }
}

function Write-EntryText($Archive, [string]$Name, [string]$Content) {
    $entry = $Archive.CreateEntry($Name, [IO.Compression.CompressionLevel]::Optimal)
    $writer = [IO.StreamWriter]::new($entry.Open(), $utf8)
    try { $writer.Write($Content) } finally { $writer.Dispose() }
}

$jar = [IO.Compression.ZipFile]::OpenRead($sourcePath)
try {
    $manifestEntry = $jar.GetEntry('META-INF/MANIFEST.MF')
    $indexEntry = $jar.GetEntry('BOOT-INF/classpath.idx')
    $loaderEntry = $jar.GetEntry('org/springframework/boot/loader/launch/PropertiesLauncher.class')
    if (-not $manifestEntry -or -not $indexEntry -or -not $loaderEntry -or (Get-LockedDependencies $sourcePath)) {
        throw 'Use the executable Spring Boot JAR produced by Maven, including its nested dependencies.'
    }
    $names = @([regex]::Matches((Read-EntryText $indexEntry), '(?m)^- "(BOOT-INF/lib/[^"]+\.jar)"\s*$') |
        ForEach-Object { $_.Groups[1].Value })
    $nestedJars = @($jar.Entries | Where-Object { $_.FullName -like 'BOOT-INF/lib/*.jar' })
    if (-not $names.Count -or $names.Count -ne $nestedJars.Count) {
        throw 'The nested JARs do not match the original Spring Boot classpath index.'
    }
    $repositoryFiles = @{}
    foreach ($repo in (Get-MavenRepositories | Select-Object -Unique)) {
        if (-not [IO.Directory]::Exists($repo)) { continue }
        $repoPath = [IO.Path]::GetFullPath($repo).TrimEnd('\') + '\'
        foreach ($file in (Get-ChildItem -LiteralPath $repoPath -Recurse -File -Filter '*.jar')) {
            if (-not $repositoryFiles.ContainsKey($file.Name)) { $repositoryFiles[$file.Name] = @() }
            $relative = $file.FullName.Substring($repoPath.Length).Replace('\', '/')
            $repositoryFiles[$file.Name] += @{ Path = $relative; FullName = $file.FullName }
        }
    }

    $artifacts = foreach ($name in $names) {
        # Spring Boot bundles these tools for build-time layer extraction.
        if ($name -like 'BOOT-INF/lib/spring-boot-jarmode-tools-*.jar') { continue }
        $entry = $jar.GetEntry($name)
        if (-not $entry) { throw "Missing nested library: $name" }
        $stream = $entry.Open()
        $hash = [Security.Cryptography.SHA256]::Create()
        try {
            $checksum = [BitConverter]::ToString($hash.ComputeHash($stream)).Replace('-', '').ToLowerInvariant()
        } finally {
            $hash.Dispose()
            $stream.Dispose()
        }
        $filename = [IO.Path]::GetFileName($name)
        $locations = @($repositoryFiles[$filename] | Where-Object { $_ -and (Get-FileSha256 $_.FullName) -ceq $checksum } |
            ForEach-Object Path | Select-Object -Unique)
        if ($locations.Count -ne 1) {
            throw "Could not map $filename to a unique Maven repository coordinate. Build the full JAR first to populate the local repository."
        }
        [ordered]@{ path = $locations[0]; sha256 = $checksum }
    }
    $manifest = (Read-EntryText $manifestEntry).Replace('Main-Class: org.springframework.boot.loader.launch.JarLauncher',
                                                       'Main-Class: org.springframework.boot.loader.launch.PropertiesLauncher')
    $manifest = [regex]::Replace($manifest, '(?m)^Spring-Boot-(?:Lib|Classpath-Index|Layers-Index):[^\r\n]*\r?\n', '')
    $target = [IO.Compression.ZipFile]::Open($staging, [IO.Compression.ZipArchiveMode]::Create)
    try {
        Write-EntryText $target $manifestEntry.FullName $manifest
        $lock = [ordered]@{ schema = 1; artifacts = @($artifacts) }
        Write-EntryText $target 'META-INF/neu-chronicle/dependencies.json' (ConvertTo-Json -InputObject $lock -Depth 4 -Compress)
        foreach ($entry in $jar.Entries) {
            if ($entry.FullName -eq $manifestEntry.FullName -or $entry.FullName.StartsWith($prefix) -or
                $entry.FullName -in @('BOOT-INF/classpath.idx', 'BOOT-INF/layers.idx')) { continue }
            $copy = $target.CreateEntry($entry.FullName, [IO.Compression.CompressionLevel]::Optimal)
            $copy.LastWriteTime = $entry.LastWriteTime
            $inputStream = $entry.Open()
            $outputStream = $copy.Open()
            try { $inputStream.CopyTo($outputStream) }
            finally { $outputStream.Dispose(); $inputStream.Dispose() }
        }
    } finally {
        $target.Dispose()
    }
    $verified = Get-LockedDependencies $staging
    if ($verified.Artifacts.Count -ne $artifacts.Count) { throw 'The generated JAR dependency list could not be verified.' }
    Move-Item -LiteralPath $staging -Destination $outputPath -Force
    Write-Host "Created lightweight JAR with $($artifacts.Count) locked dependencies: $outputPath"
} finally {
    $jar.Dispose()
    if ([IO.File]::Exists($staging)) { [IO.File]::Delete($staging) }
}

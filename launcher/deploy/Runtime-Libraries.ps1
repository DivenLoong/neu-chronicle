function Get-FileSha256([string]$Path) {
    $stream = [IO.File]::OpenRead($Path)
    $hasher = [Security.Cryptography.SHA256]::Create()
    try {
        return [BitConverter]::ToString($hasher.ComputeHash($stream)).Replace('-', '').ToLowerInvariant()
    } finally {
        $hasher.Dispose()
        $stream.Dispose()
    }
}

function Get-MavenRepositories {
    $userHome = if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }
    $mavenHome = if ($env:MAVEN_USER_HOME) { $env:MAVEN_USER_HOME } else { Join-Path $userHome '.m2' }
    if ($env:M2_REPO) { $env:M2_REPO }
    $settingsFile = Join-Path $mavenHome 'settings.xml'
    if (Test-Path -LiteralPath $settingsFile -PathType Leaf) {
        try {
            $settings = New-Object System.Xml.XmlDocument
            $settings.XmlResolver = $null
            $settings.Load($settingsFile)
            $local = $settings.SelectSingleNode("/*[local-name()='settings']/*[local-name()='localRepository']")
            if ($local) {
                $configured = $local.InnerText.Trim().Replace('${user.home}', $userHome)
                if ([IO.Path]::IsPathRooted($configured)) { $configured }
            }
        } catch {
            Write-Verbose "Could not read Maven settings at $settingsFile."
        }
    }
    Join-Path $mavenHome 'repository'
    Join-Path (Join-Path $userHome '.m2') 'repository'
}

function Get-LockedDependencies([string]$JarPath) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [IO.Compression.ZipFile]::OpenRead($JarPath)
    try {
        $entry = $archive.GetEntry('META-INF/neu-chronicle/dependencies.json')
        if (-not $entry) {
            if ($archive.Entries.FullName -like 'BOOT-INF/lib/*.jar') { return }
            throw 'The application JAR is missing its runtime dependency list.'
        }
        $reader = [IO.StreamReader]::new($entry.Open())
        try { $raw = $reader.ReadToEnd() } finally { $reader.Dispose() }
        $lock = ConvertFrom-Json -InputObject $raw
        if ($lock.schema -ne 1 -or -not $lock.artifacts) {
            throw 'The application JAR contains an unsupported runtime dependency list.'
        }
        $names = @{}
        foreach ($artifact in $lock.artifacts) {
            if ($artifact.path -cnotmatch '^(?:[a-zA-Z0-9_-][a-zA-Z0-9_.-]*/){3,}[a-zA-Z0-9_-][a-zA-Z0-9_.-]*\.jar$' -or
                $artifact.sha256 -cnotmatch '^[a-f0-9]{64}$') {
                throw 'The application JAR contains invalid dependency metadata.'
            }
            $name = [IO.Path]::GetFileName([string]$artifact.path)
            if ($names.ContainsKey($name)) { throw "Duplicate dependency filename: $name" }
            $names[$name] = $true
        }
        $sha256 = [Security.Cryptography.SHA256]::Create()
        try {
            $hash = $sha256.ComputeHash([Text.Encoding]::UTF8.GetBytes($raw))
            $key = [BitConverter]::ToString($hash).Replace('-', '').Substring(0, 20).ToLowerInvariant()
        } finally {
            $sha256.Dispose()
        }
        return @{ Key = $key; Artifacts = $lock.artifacts }
    } finally {
        $archive.Dispose()
    }
}

function Save-VerifiedLibrary([string]$Destination, [string]$Checksum, [string]$LocalSource, [string]$RepositoryPath) {
    $temp = $Destination + '.' + [guid]::NewGuid().ToString('N') + '.part'
    $oldFile = $temp + '.old'
    try {
        if ($LocalSource) {
            [IO.File]::Copy($LocalSource, $temp)
        } else {
            $uri = "https://repo.maven.apache.org/maven2/$RepositoryPath"
            Invoke-WebRequest -Uri $uri -UseBasicParsing -TimeoutSec 60 -OutFile $temp
        }
        if ((Get-FileSha256 $temp) -cne $Checksum) {
            throw 'SHA-256 did not match the version recorded in the application.'
        }
        try {
            [IO.File]::Move($temp, $Destination)
        } catch [IO.IOException] {
            if (-not [IO.File]::Exists($Destination)) { throw }
            if ((Get-FileSha256 $Destination) -cne $Checksum) {
                [IO.File]::Replace($temp, $Destination, $oldFile)
            }
        }
    } finally {
        if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) }
        if ([IO.File]::Exists($oldFile)) { [IO.File]::Delete($oldFile) }
    }
}

function Resolve-RuntimeLibraries([string]$JarPath, [string]$CacheRoot) {
    $lock = Get-LockedDependencies $JarPath
    if (-not $lock) { return }
    $libraryRoot = Join-Path (Join-Path $CacheRoot 'libraries') $lock.Key
    $libraries = Join-Path $libraryRoot 'lib'
    New-Item -ItemType Directory -Path $libraries -Force | Out-Null
    $repositories = @(Get-MavenRepositories | Select-Object -Unique)
    $missing = @()
    $classpath = foreach ($artifact in $lock.Artifacts) {
        $filename = [IO.Path]::GetFileName([string]$artifact.path)
        $destination = Join-Path $libraries $filename
        if (-not [IO.File]::Exists($destination) -or (Get-FileSha256 $destination) -cne $artifact.sha256) {
            $localSource = foreach ($repository in $repositories) {
                $candidate = Join-Path $repository $artifact.path
                if ([IO.File]::Exists($candidate) -and (Get-FileSha256 $candidate) -ceq $artifact.sha256) {
                    $candidate
                    break
                }
            }
            if ($localSource) {
                Save-VerifiedLibrary $destination $artifact.sha256 $localSource $artifact.path
            } else {
                $missing += @{ Artifact = $artifact; Destination = $destination; Name = $filename }
            }
        }
        "lib/$filename"
    }
    $total = $classpath.Count
    Write-Host ("Application libraries available locally: {0}/{1}." -f ($total - $missing.Count), $total)
    $oldProtocol = [Net.ServicePointManager]::SecurityProtocol
    $ProgressPreference = 'SilentlyContinue'
    try {
        [Net.ServicePointManager]::SecurityProtocol = $oldProtocol -bor [Net.SecurityProtocolType]::Tls12
        $index = 0
        foreach ($item in $missing) {
            $index++
            Write-Host "Downloading application library ${index}/$($missing.Count): $($item.Name)"
            try {
                Save-VerifiedLibrary $item.Destination $item.Artifact.sha256 $null $item.Artifact.path
            } catch {
                throw "Library setup failed for $($item.Name): $($_.Exception.Message) Check access to repo.maven.apache.org and run the launcher again."
            }
        }
    } finally {
        [Net.ServicePointManager]::SecurityProtocol = $oldProtocol
    }
    return @{
        Home = $libraryRoot
        Path = $classpath -join ','
    }
}

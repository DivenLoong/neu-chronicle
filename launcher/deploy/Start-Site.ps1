param([switch]$NoBrowser, [switch]$Stop)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$bundledJava = Join-Path $root 'runtime\bin\java.exe'
$jar = Join-Path $root 'app\neu-chronicle.jar'
$run = Join-Path $root '.chronicle'
$stateFile = Join-Path $run 'process.json'
$accountsFile = Join-Path $run 'accounts.txt'
$stdout = Join-Path $run 'site.log'
$stderr = Join-Path $run 'site-error.log'

function Test-CompatibleJava([string]$Path) {
    if (-not $Path -or -not (Test-Path -LiteralPath $Path -PathType Leaf)) { return $false }
    $ErrorActionPreference = 'Continue'
    $properties = (& $Path '-XshowSettings:properties' '-version' 2>&1 | Out-String)
    $majorVersion = [regex]::Match($properties, '(?m)^\s*java\.specification\.version\s*=\s*(\d+)\s*$')
    return $LASTEXITCODE -eq 0 -and $majorVersion.Success -and
        [int]$majorVersion.Groups[1].Value -ge 17 -and
        $properties -match '(?m)^\s*sun\.arch\.data\.model\s*=\s*64\s*$'
}

function Get-InstalledJavaPaths {
    if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME.Trim('"') 'bin\java.exe' }
    Get-Command java.exe -CommandType Application -All -ErrorAction SilentlyContinue |
        ForEach-Object Source

    foreach ($hive in @('HKLM:', 'HKCU:')) {
        foreach ($kind in @('JDK', 'JRE', 'Java Development Kit', 'Java Runtime Environment')) {
            Get-ChildItem -LiteralPath "$hive\SOFTWARE\JavaSoft\$kind" -ErrorAction SilentlyContinue |
                ForEach-Object {
                    $home = $_.GetValue('JavaHome')
                    if ($home) { Join-Path $home 'bin\java.exe' }
                }
        }
    }
    $programs = @($env:ProgramW6432, $env:ProgramFiles, (Join-Path $env:LOCALAPPDATA 'Programs'))
    foreach ($directory in ($programs | Where-Object { $_ } | Select-Object -Unique)) {
        foreach ($vendor in @('Java', 'Eclipse Adoptium', 'AdoptOpenJDK', 'Microsoft', 'Amazon Corretto', 'Azul Systems', 'BellSoft', 'Semeru')) {
            Get-ChildItem -LiteralPath (Join-Path $directory $vendor) -Directory -ErrorAction SilentlyContinue |
                ForEach-Object { Join-Path $_.FullName 'bin\java.exe' }
        }
    }
}

function Install-Temurin([string]$CacheDirectory) {
    $javaPath = Join-Path $CacheDirectory 'bin\java.exe'
    $parent = Split-Path -Parent $CacheDirectory
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
    $staging = [IO.Path]::GetFullPath((Join-Path $parent ('download-' + [guid]::NewGuid().ToString('N'))))
    New-Item -ItemType Directory -Path $staging | Out-Null
    $ProgressPreference = 'SilentlyContinue'
    $oldProtocol = [Net.ServicePointManager]::SecurityProtocol
    try {
        [Net.ServicePointManager]::SecurityProtocol = $oldProtocol -bor [Net.SecurityProtocolType]::Tls12
        $api = 'https://api.adoptium.net/v3/assets/latest/17/hotspot?architecture=x64&image_type=jre&os=windows&vendor=eclipse'
        Write-Host 'Downloading Eclipse Temurin 17 (Windows x64). This can take a few minutes.'
        $asset = @(Invoke-RestMethod -Uri $api -TimeoutSec 30)[0]
        $package = $asset.binary.package
        if ($package.link -notmatch '^https://github\.com/adoptium/temurin17-binaries/releases/download/[^/]+/OpenJDK17U-jre_x64_windows_hotspot_[^/]+\.zip$' -or
            $package.checksum -notmatch '^[0-9a-f]{64}$') {
            throw 'Adoptium did not return a valid Windows x64 JRE ZIP and SHA-256 checksum.'
        }

        $zip = Join-Path $staging 'java.zip'
        Invoke-WebRequest -Uri $package.link -TimeoutSec 240 -UseBasicParsing -OutFile $zip
        if ((Get-FileSha256 $zip) -ine $package.checksum) {
            throw 'The downloaded Java archive did not pass SHA-256 verification.'
        }
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $extracted = Join-Path $staging 'extracted'
        [IO.Compression.ZipFile]::ExtractToDirectory($zip, $extracted)
        $homes = @(Get-ChildItem -LiteralPath $extracted -Directory |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'bin\java.exe') -PathType Leaf })
        if ($homes.Count -ne 1 -or -not (Test-CompatibleJava (Join-Path $homes[0].FullName 'bin\java.exe'))) {
            throw 'The downloaded Java runtime could not be started.'
        }

        try {
            [IO.Directory]::Move($homes[0].FullName, $CacheDirectory)
        } catch [IO.IOException] {
            if (-not (Test-CompatibleJava $javaPath)) { throw }
        }
        return $javaPath
    } catch {
        throw "Java setup failed: $($_.Exception.Message) Check the network or install a 64-bit Java 17 or newer and set JAVA_HOME."
    } finally {
        [Net.ServicePointManager]::SecurityProtocol = $oldProtocol
        if ((Split-Path -Parent $staging) -ieq (Resolve-Path -LiteralPath $parent).Path -and
            (Split-Path -Leaf $staging) -match '^download-[0-9a-f]{32}$') {
            Remove-Item -LiteralPath $staging -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

function Resolve-Java([string]$CacheRoot) {
    $cachedJava = Join-Path $CacheRoot 'runtime\temurin-17-x64'
    $cachePath = Join-Path $cachedJava 'bin\java.exe'
    foreach ($candidate in (@(Get-InstalledJavaPaths) + @($cachePath, $bundledJava) | Select-Object -Unique)) {
        if (Test-CompatibleJava $candidate) { return $candidate }
    }
    return Install-Temurin $cachedJava
}

function Get-MaxHeapMiB {
    try {
        $os = Get-CimInstance -ClassName Win32_OperatingSystem -OperationTimeoutSec 5
        if ($null -eq $os.FreePhysicalMemory) { throw 'No physical memory information returned.' }
        $freeMiB = $os.FreePhysicalMemory / 1024
    } catch {
        Write-Host 'Available memory could not be read. Using a 384 MiB heap cap.'
        return 384
    }
    if ($freeMiB -lt 1024) { $heapMiB = 256 }
    elseif ($freeMiB -lt 2048) { $heapMiB = 384 }
    elseif ($freeMiB -lt 4096) { $heapMiB = 512 }
    else { $heapMiB = 768 }
    Write-Host ('Available physical memory: {0:N0} MiB. Java heap cap: {1} MiB.' -f $freeMiB, $heapMiB)
    if ($freeMiB -lt 512) { Write-Warning 'Less than 512 MiB of memory is free. Close unused applications if startup fails.' }
    return $heapMiB
}

function Get-SiteProcess {
    if (-not (Test-Path -LiteralPath $stateFile -PathType Leaf)) { return }
    $saved = Get-Content -LiteralPath $stateFile -Raw | ConvertFrom-Json
    $running = Get-Process -Id $saved.pid -ErrorAction SilentlyContinue
    $recordedJava = if ($saved.javaPath) { [string]$saved.javaPath } else { $bundledJava }
    if ($running -and $running.Path -ieq $recordedJava -and
        [string]$running.StartTime.ToUniversalTime().Ticks -eq $saved.startedTicks) {
        return $saved
    }
}

function Test-Site([string]$Address, [bool]$RequireSeed) {
    try {
        $response = Invoke-WebRequest -Uri $Address -UseBasicParsing -TimeoutSec 2
        return $response.StatusCode -eq 200 -and $response.Content -match 'NEU Chronicle' -and
            (-not $RequireSeed -or $response.Content -match 'home-remarks-title')
    } catch {
        return $false
    }
}

function New-Password {
    $bytes = New-Object byte[] 16
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    try { $rng.GetBytes($bytes) } finally { $rng.Dispose() }
    return 'NEU-' + [BitConverter]::ToString($bytes).Replace('-', '') + '!'
}

function Get-LocalPort {
    foreach ($candidate in 8080..8115) {
        $listener = [Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback, $candidate)
        try {
            $listener.Start()
            return $candidate
        } catch [Net.Sockets.SocketException] {
            # Continue when another local process is listening on this port.
        } finally {
            $listener.Stop()
        }
    }
    throw 'No available local port in 8080-8115.'
}

function Show-Site([string]$Address) {
    Write-Host ''
    Write-Host "NEU Chronicle is ready at $Address"
    Write-Host "Administrator: $($credentials[0]) | $($credentials[1])"
    Write-Host "Demo visitor:  neu_demo_hallwalk | $($credentials[2])"
    Write-Host "Credentials: $accountsFile"
    if (-not $NoBrowser) {
        try { Start-Process $Address } catch { Write-Host "Open $Address in a browser." }
    }
}

New-Item -ItemType Directory -Force -Path $run | Out-Null
$lockPath = Join-Path $run 'launcher.lock'
try {
    $lock = [IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
} catch [IO.IOException] {
    Write-Host 'Another launcher is working. Wait for its window to finish.'
    exit 0
}

try {
    $saved = Get-SiteProcess
    if ($Stop) {
        if ($saved) {
            Stop-Process -Id $saved.pid
            Wait-Process -Id $saved.pid -Timeout 12 -ErrorAction SilentlyContinue
            if (Get-SiteProcess) { throw 'The site process is still stopping. Check again in a moment.' }
            Write-Host 'NEU Chronicle has stopped.'
        } else {
            Write-Host 'No NEU Chronicle process is running from this folder.'
        }
        exit 0
    }

    if (-not (Test-Path -LiteralPath $jar -PathType Leaf)) {
        throw "File missing: $jar. Keep app and deploy next to the launcher."
    }
    if ($saved -and -not (Test-Site $saved.address $false)) {
        throw "The recorded site process is still running. Stop it using the stop launcher and open again. Logs: $stdout"
    }
    if (-not (Test-Path -LiteralPath $accountsFile)) {
        if (Test-Path -LiteralPath (Join-Path $run 'data\chronicle.mv.db')) {
            throw "The database already exists. Restore its matching accounts.txt before starting: $accountsFile"
        }
        $tempAccounts = Join-Path $run 'accounts.next'
        @('curator', (New-Password), (New-Password)) | Set-Content -LiteralPath $tempAccounts -Encoding ASCII
        Move-Item -LiteralPath $tempAccounts -Destination $accountsFile -Force
    }
    $credentials = @(Get-Content -LiteralPath $accountsFile)
    if ($credentials.Count -ne 3 -or $credentials[1].Length -lt 8 -or $credentials[2].Length -lt 8) {
        throw "Invalid credentials file: $accountsFile"
    }
    if ($saved) {
        Show-Site $saved.address
        exit 0
    }

    . (Join-Path $PSScriptRoot 'Runtime-Libraries.ps1')
    $cacheRoot = Join-Path $env:LOCALAPPDATA 'NEU-Chronicle'
    $java = Resolve-Java $cacheRoot
    Write-Host "Using Java: $java"
    $libraries = Resolve-RuntimeLibraries $jar $cacheRoot
    $heapMiB = Get-MaxHeapMiB
    $initialDatabase = -not (Test-Path -LiteralPath (Join-Path $run 'data\chronicle.mv.db'))
    $port = Get-LocalPort
    $address = "http://127.0.0.1:$port/"
    $env:CHRONICLE_ADMIN_USER = $credentials[0]
    $env:CHRONICLE_ADMIN_PASSWORD = $credentials[1]
    $env:CHRONICLE_DEMO_PASSWORD = $credentials[2]

    Write-Host "Starting NEU Chronicle at $address ..."
    $arguments = @('-Xms64m', "-Xmx${heapMiB}m")
    if ($libraries) {
        $arguments += @(('"-Dloader.home={0}"' -f $libraries.Home), "-Dloader.path=$($libraries.Path)")
    }
    $arguments += @('-jar', ('"{0}"' -f $jar), '--spring.profiles.active=default',
                    '--server.address=127.0.0.1', "--server.port=$port")
    $process = Start-Process -FilePath $java -ArgumentList $arguments -WorkingDirectory $run -WindowStyle Hidden -RedirectStandardOutput $stdout -RedirectStandardError $stderr -PassThru
    $deadline = [DateTime]::UtcNow.AddSeconds(90)
    $ready = $false
    while ([DateTime]::UtcNow -lt $deadline -and -not $process.HasExited) {
        if (Test-Site $address $initialDatabase) {
            $ready = @(Get-NetTCPConnection -LocalAddress 127.0.0.1 -LocalPort $port -State Listen -ErrorAction SilentlyContinue |
                Where-Object OwningProcess -eq $process.Id).Count -gt 0
            if ($ready) { break }
        }
        Start-Sleep -Milliseconds 450
    }
    if (-not $ready) {
        if (-not $process.HasExited) { Stop-Process -Id $process.Id }
        throw "The site did not start. See $stdout and $stderr"
    }
    [ordered]@{ pid = $process.Id; startedTicks = [string]$process.StartTime.ToUniversalTime().Ticks
        address = $address; javaPath = $process.Path } |
        ConvertTo-Json | Set-Content -LiteralPath $stateFile -Encoding UTF8
    Show-Site $address
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
} finally {
    $lock.Dispose()
}

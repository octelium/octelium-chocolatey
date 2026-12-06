$ErrorActionPreference = 'Stop'

$arch = (Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment' -Name PROCESSOR_ARCHITECTURE).PROCESSOR_ARCHITECTURE

if ($arch -eq 'ARM64') {
    $url  = "https://github.com/octelium/octelium-desktop/releases/download/v0.7.0/octelium-desktop-windows-arm64-Octelium.Desktop_0.7.0_arm64_en-US.msi"
    $hash = "fa5b92f88b62fda466899184ad303f3fdf568ec3553d58bbbaceb7cbb8be8627"
} elseif ($arch -eq 'AMD64') {
    $url  = "https://github.com/octelium/octelium-desktop/releases/download/v0.7.0/octelium-desktop-windows-amd64-Octelium.Desktop_0.7.0_x64_en-US.msi"
    $hash = "321e94c7131a2a64f73cdb06694471ff5c1f197fdee033c6e9186e984e0fe098"
} else {
    throw 'Octelium Desktop requires an x64 or ARM64 version of Windows.'
}

$packageArgs = @{
    packageName    = 'octelium-desktop'
    fileType       = 'msi'
    silentArgs     = "/quiet /norestart"
    validExitCodes = @(0, 3010, 1641)
    softwareName   = 'Octelium Desktop'
    url64bit       = $url
    checksum64     = $hash
    checksumType64 = 'sha256'
}

Install-ChocolateyPackage @packageArgs

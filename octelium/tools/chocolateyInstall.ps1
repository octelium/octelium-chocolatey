$ErrorActionPreference = 'Stop'

$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'amd64' }

if ($arch -eq 'arm64') {
    $urlOctelium    = "https://github.com/octelium/octelium/releases/download/v0.54.0/octelium-0.54.0-arm64.msi"
    $hashOctelium   = "c317a7dd9cb70f804a6258a9d512af80b6f05cd4592cd7ff67817e5703a2d697"
    $urlOcteliumctl = "https://github.com/octelium/octelium/releases/download/v0.54.0/octeliumctl-0.54.0-arm64.msi"
    $hashOcteliumctl= "fcb740635f5fbe78843f24a426559fb65d1bad168753d38a6d7445a27601b2b5"
    $urlOctops      = "https://github.com/octelium/octelium/releases/download/v0.54.0/octops-0.54.0-arm64.msi"
    $hashOctops     = "23d2df15c96d6e65910dbe540e33d3b7da254a0724a707573085e64bc3a3d356"
} else {
    $urlOctelium    = "https://github.com/octelium/octelium/releases/download/v0.54.0/octelium-0.54.0-amd64.msi"
    $hashOctelium   = "439e6c7e4514b8992b29900116af611095f5b10126c52c10689ce3c73066f4f4"
    $urlOcteliumctl = "https://github.com/octelium/octelium/releases/download/v0.54.0/octeliumctl-0.54.0-amd64.msi"
    $hashOcteliumctl= "6f5b020beb7360a993fa496fd08d2691d7a4d36dd88e08ed1d6e5fb9c38cc1ec"
    $urlOctops      = "https://github.com/octelium/octelium/releases/download/v0.54.0/octops-0.54.0-amd64.msi"
    $hashOctops     = "a1b41e9bbf312dea96163f32fc015810a79e6cc1fcdd1d06f034f9548832763d"
}

$packageArgs = @{
    packageName    = 'octelium'
    fileType       = 'msi'
    silentArgs     = "/quiet /norestart"
    validExitCodes = @(0, 3010, 1641) # 3010 is 'Restart Required'
}

Install-ChocolateyPackage @packageArgs -Url $urlOctelium -Checksum $hashOctelium -ChecksumType 'sha256'
Install-ChocolateyPackage @packageArgs -Url $urlOcteliumctl -Checksum $hashOcteliumctl -ChecksumType 'sha256'
Install-ChocolateyPackage @packageArgs -Url $urlOctops -Checksum $hashOctops -ChecksumType 'sha256'
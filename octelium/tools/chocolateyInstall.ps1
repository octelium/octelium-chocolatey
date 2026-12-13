$ErrorActionPreference = 'Stop'

$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'amd64' }

if ($arch -eq 'arm64') {
    $urlOctelium    = "https://github.com/octelium/octelium/releases/download/v0.55.0/octelium-0.55.0-arm64.msi"
    $hashOctelium   = "4233eb56e3732f825bc27a8fc9d558dcb5948f25dc4a1dd3287d391d31af16c7"
    $urlOcteliumctl = "https://github.com/octelium/octelium/releases/download/v0.55.0/octeliumctl-0.55.0-arm64.msi"
    $hashOcteliumctl= "02e0e2d856f4fa46ae40cf59bdf32116026e5e1c701c004a81073ceabbecadf6"
    $urlOctops      = "https://github.com/octelium/octelium/releases/download/v0.55.0/octops-0.55.0-arm64.msi"
    $hashOctops     = "70ca97dccdd745f1283a09aa05e4d7062f3ce4de7ccf693fffd95ab46035851c"
} else {
    $urlOctelium    = "https://github.com/octelium/octelium/releases/download/v0.55.0/octelium-0.55.0-amd64.msi"
    $hashOctelium   = "d0b4cc9230499ee4a045998ae8be3e2cd9bbacfb9396c5be7ea44fd01193001b"
    $urlOcteliumctl = "https://github.com/octelium/octelium/releases/download/v0.55.0/octeliumctl-0.55.0-amd64.msi"
    $hashOcteliumctl= "20ec040e5c5f3c4e9f907863bc8c46b7c687a2a556a292402edcb9dba6627264"
    $urlOctops      = "https://github.com/octelium/octelium/releases/download/v0.55.0/octops-0.55.0-amd64.msi"
    $hashOctops     = "6ae597c5ca6383187c480d443e168fd1f5f763f6c17bf8abb54067855395bcf9"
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
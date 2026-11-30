$ErrorActionPreference = 'Stop'

$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'amd64' }

if ($arch -eq 'arm64') {
    $urlOctelium    = "https://github.com/octelium/octelium/releases/download/v0.53.0/octelium-0.53.0-arm64.msi"
    $hashOctelium   = "3c6b1d001b2b37c8b0d32f5edf3ba3d701b0c441b2bf110431134d32df6fad4b"
    $urlOcteliumctl = "https://github.com/octelium/octelium/releases/download/v0.53.0/octeliumctl-0.53.0-arm64.msi"
    $hashOcteliumctl= "876161594b08ff131a09d263df33d3aafbe650c8b04522cd88bfbb6ec8a2e048"
    $urlOctops      = "https://github.com/octelium/octelium/releases/download/v0.53.0/octops-0.53.0-arm64.msi"
    $hashOctops     = "43492e965e518492227815a6e132529b67b3b301d85e8e94e928fd8a7c7bf007"
} else {
    $urlOctelium    = "https://github.com/octelium/octelium/releases/download/v0.53.0/octelium-0.53.0-amd64.msi"
    $hashOctelium   = "61874b8c1cf4c4b297e0ea22e16127a413d58ce8618c129e3a163ed190fb2e97"
    $urlOcteliumctl = "https://github.com/octelium/octelium/releases/download/v0.53.0/octeliumctl-0.53.0-amd64.msi"
    $hashOcteliumctl= "7e840cfc6d8fe11f0a1490bef97f905fd47907a1b6b7b1f3a75a57fcb1eb55a0"
    $urlOctops      = "https://github.com/octelium/octelium/releases/download/v0.53.0/octops-0.53.0-amd64.msi"
    $hashOctops     = "14ecd159ba68399b3f673f1c08140a6cd0ff82ebdbb5ee82684f79177bb99b7e"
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
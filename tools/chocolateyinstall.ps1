$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  SoftwareName   = 'Tailscale'
  PackageName    = $env:ChocolateyPackageName
  UnzipLocation  = $toolsDir
  FileType       = 'msi'

  SilentArgs     = '/quiet'
  ValidExitCodes = @(0)
}

if ($env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')) {
  # Windows on ARM
  $packageArgs += @{
    Url          = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.4-arm64.msi'
    Checksum     = '366413e70031a8f1768a1b30e0b836b7339e62160796451412561ca716073338'
    ChecksumType = 'sha256'
  }
}
else {
  # Windows on x86 or x64
  $packageArgs += @{
    Url            = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.4-x86.msi'
    Checksum       = '2cfc70c48dc47d700b390e5209ab5c75c10a0d4ee3ff16758c0906cabfe5c92d'
    ChecksumType   = 'sha256'

    Url64Bit       = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.4-amd64.msi'
    Checksum64     = '9686848637e3f499532ef714bfe30709b15515f2b9a7173da95cc0ca549ac3ad'
    ChecksumType64 = 'sha256'
  }
}

Install-ChocolateyPackage @packageArgs

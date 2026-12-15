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
    Url          = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.6-arm64.msi'
    Checksum     = 'a1eee062b29e7cb4464e212d29aa7f2c7dad526ba2ac710d1d8070515e0b0e99'
    ChecksumType = 'sha256'
  }
}
else {
  # Windows on x86 or x64
  $packageArgs += @{
    Url            = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.6-x86.msi'
    Checksum       = '3a0e9ac581a2e2e98b7ce4347beb3f6d81d1e73fab65c170c0e93fe8cce0ce71'
    ChecksumType   = 'sha256'

    Url64Bit       = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.6-amd64.msi'
    Checksum64     = '9b7bef47bc3b6eb717118fc591413321eb0737c59b801c5347ec71dd25cab38b'
    ChecksumType64 = 'sha256'
  }
}

Install-ChocolateyPackage @packageArgs

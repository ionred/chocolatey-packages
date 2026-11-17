$ErrorActionPreference = 'Stop';

$version = '158.0.4370.26'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/f87810b2-b702-449b-b534-0b8ae9d739c1/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/1fe3ee62-396a-4bac-b2c8-d326faf255b1/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '5FFF243FD96C21957562341D6D36306F762D831F4465D8F7534E4CB8E59929BB'
  checksumType  = 'sha256'
  checksum64    = 'A5938225A920A619059D8F6C13DC08214C94A1E71F342502EE35A37DAC5CDA05'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









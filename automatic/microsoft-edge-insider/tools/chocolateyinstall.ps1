$ErrorActionPreference = 'Stop';

$version = '160.0.4443.21'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/e0d07a06-1946-446e-87ec-69dd9ebea18b/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/9a8decdf-709c-4aec-939b-3c2ef300694f/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '34D82A1093166F6112909442EEDF5024DA83366B566A84E331E056F5DD28AAE0'
  checksumType  = 'sha256'
  checksum64    = '78C7800F0E4E5B08EFE4608570DC013DAB90AFDDB4A5755A98D5442B18BE35D8'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









$ErrorActionPreference = 'Stop';

$version = '161.0.4469.28'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/fbdf637b-87ba-40af-8682-4df32f903fa5/MicrosoftEdgeDevEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/edb1f027-3b01-44d2-b754-83c3b440042c/MicrosoftEdgeDevEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Dev'
  checksum32    = '1678089269F0168DD2CD1426124323B020CCDAF6550400F8C4AF3753C16CC321'
  checksumType  = 'sha256'
  checksum64    = '9BC57E6A6CD80975EB77BE6FE866710E467F20DFFB1136DE27EB641F025804DF'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









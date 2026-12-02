$ErrorActionPreference = 'Stop';

$version = '159.0.4402.36'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/ed31c23a-f3bc-409d-bdbd-2c9800c4ea46/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/bdd0090c-6b7c-4b9b-8797-c346150630d3/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '5DDEB63A90ADBEB552E3AFAF193524E3E28AB0BECDD2D66B6F48320CEA072880'
  checksumType  = 'sha256'
  checksum64    = 'B6EFCA9FCF0DCFF210D73D18C071F3210092559FFC275A1FB999B90564D94B05'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









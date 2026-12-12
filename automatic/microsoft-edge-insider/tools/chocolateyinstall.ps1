$ErrorActionPreference = 'Stop';

$version = '160.0.4443.13'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/e8822810-3f2e-403c-8d29-6d7301e7b675/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/aa9cc8f7-930c-45a4-a25a-8859b8ca50a9/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '9B2F142F1E7CE5CC1BF31F2D6C216E8F26957546D869CCC86875A11950D1E2FC'
  checksumType  = 'sha256'
  checksum64    = 'AA43D787A486D94BBE405E4DD23EE92CB7134279BC06E774F39E224FA954BFAD'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









$ErrorActionPreference = 'Stop';

$version = '160.0.4443.8'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/12d873a0-baa6-4471-9b7d-edf31c91db8a/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/91c267e9-8393-4848-b549-607684b346bc/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '851C76F7F425F44A69B99BA355343BCFBC67EC38897C67224CDF387168D80DBE'
  checksumType  = 'sha256'
  checksum64    = '3F13A4517AED79E177450A27E5FF003FDD9C3DEBBF1C599A731AB6098924AD24'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









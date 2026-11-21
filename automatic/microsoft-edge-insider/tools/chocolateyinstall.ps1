$ErrorActionPreference = 'Stop';

$version = '159.0.4402.13'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/e3f10296-2769-495c-8de8-af386f6f5ff8/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/c7639a42-a79a-465f-9534-55e16a67de45/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '79B7ED2079E2277891B7B179E5424926E3EA5F2A592478CAC94E6791A7F6D0DC'
  checksumType  = 'sha256'
  checksum64    = '67BF795A970E537AF59138D1968AEDCA21B8A42915968BE796870059046B76F3'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









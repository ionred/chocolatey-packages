$ErrorActionPreference = 'Stop';

$version = '160.0.4443.35'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/68a995ec-beaa-43d4-8a6e-5e0873c4d812/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/da3a667b-9344-4a07-ae56-60eadbcea3f2/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '0C18CFAAD0384815B1877BEE24243B256DE28C297506B2A2BB04AB5DD84DCAE1'
  checksumType  = 'sha256'
  checksum64    = '33AEEBCE4B0716116B35718DE0CE7890BA5A80E2F25B0DBC79E66B8AD84CCFD3'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









$ErrorActionPreference = 'Stop';

$version = '159.0.4402.43'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/60b5d362-e251-4661-bdc9-2884c6631b1f/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/c7956f39-f7e3-43e9-bd7d-6231097b2d53/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '1B43121465E09D3EBDDCFA9DA670DF363FFBF6656A1B4377C351CAE8A147D9BE'
  checksumType  = 'sha256'
  checksum64    = 'ECF9F3711943AE50B4586743B07A5D199C011BDA186890A6DE94959530D713D7'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









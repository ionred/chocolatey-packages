$ErrorActionPreference = 'Stop';

$version = '159.0.4402.48'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/7780e1b7-ba55-4f37-b79b-ec4bfcc20335/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/564d6c02-1bd8-4403-80de-d168f4afe397/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '67C83242759BA47D10FFF8D84EF1AD147B02255C7DA26EDED631543E7DC96E50'
  checksumType  = 'sha256'
  checksum64    = 'CBD32B48AC1D5C4FCBA5C3BEF9D8BA3979185BFD4F2B3D3A38F69A13A5470B48'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









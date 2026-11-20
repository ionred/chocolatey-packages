$ErrorActionPreference = 'Stop';

$version = '159.0.4402.7'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/12bd2219-eeef-48aa-a381-684d6a3b13c0/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/22b54cd0-b4f4-497d-a1b3-b4b5c42c617d/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = 'AA3DAF7467FB20502C6660EE57ACF5D181677F6670F2410F80CA8CF604D680CB'
  checksumType  = 'sha256'
  checksum64    = '16BF2271D7F997FC02455A7350C115925B89DE54CA86C933580A428391654E94'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









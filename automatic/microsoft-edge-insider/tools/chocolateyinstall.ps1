$ErrorActionPreference = 'Stop';

$version = '160.0.4443.27'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'MSI'
  url32bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/46292dba-0f88-4039-aafc-86231d2edef4/MicrosoftEdgeBetaEnterpriseX86.msi'
  url64bit      = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/9e46b34c-f7c1-49ff-950e-d0361ecc4562/MicrosoftEdgeBetaEnterpriseX64.msi'
  softwareName  = 'Microsoft Edge Beta'
  checksum32    = '34465F282B69B83D90A54C8405D95AE53C2F13D3C7048A6FFFCFC62959C00E40'
  checksumType  = 'sha256'
  checksum64    = '58A5F4BF91F5B22E194886CAE5173A6AFDDE92CD30D4EB717C5324B7D182B6B8'
  checksumType64= 'sha256'
  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs










    









$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$adb = "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe"
if (!(Test-Path $adb)) { $adb = (Get-Command adb -ErrorAction Stop).Source }
& $adb devices
New-Item -ItemType Directory -Path screenshots -Force | Out-Null
foreach ($name in @('home','details','profile')) {
 Read-Host "Open the $name screen in DishQuest, then press Enter"
 & $adb shell screencap -p "/sdcard/dishquest_$name.png"
 if ($LASTEXITCODE -ne 0) { throw 'Screenshot failed' }
 & $adb pull "/sdcard/dishquest_$name.png" "screenshots/$name.png"
 if ($LASTEXITCODE -ne 0) { throw 'Screenshot copy failed' }
}
$section = @'
## Screenshots

| Home | Recipe Details | Profile |
| :---: | :---: | :---: |
| <img src="screenshots/home.png" width="220"> | <img src="screenshots/details.png" width="220"> | <img src="screenshots/profile.png" width="220"> |

'@
$r = Get-Content README.md -Raw
$r = [regex]::Replace($r,'(?s)## Screenshots.*?(?=## Optional Extensions)',$section + "`n")
Set-Content README.md $r -Encoding UTF8
Write-Host 'Review the three PNG files before committing them.'

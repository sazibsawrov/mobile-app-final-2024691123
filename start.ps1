$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$target = 'D:\DishQuest'
if (Test-Path $target) { $backup = $target + '_backup_' + (Get-Date -Format 'yyyyMMdd_HHmmss'); Move-Item -LiteralPath $target -Destination $backup; Write-Host "Previous project backed up to $backup" }
flutter create --platforms=android --project-name dish_quest --org com.dishquest $target
if ($LASTEXITCODE -ne 0) { throw 'Flutter create failed' }
foreach ($name in @('lib','assets','test','pubspec.yaml','README.md','capture.ps1')) { Copy-Item (Join-Path $PSScriptRoot $name) $target -Recurse -Force }
Set-Location $target
$manifest = 'android/app/src/main/AndroidManifest.xml'
$m = Get-Content $manifest -Raw
$m = $m.Replace('<application', '<uses-permission android:name="android.permission.INTERNET" />' + "`n    " + '<application').Replace('android:label="dish_quest"','android:label="DishQuest"')
Set-Content $manifest $m -Encoding UTF8
Add-Content android/gradle.properties "`nkotlin.incremental=false`nkotlin.compiler.execution.strategy=in-process"
$id = '2024691123'
$v = flutter --version | Select-Object -First 1
(Get-Content README.md -Raw -Encoding UTF8).Replace('STUDENT_ID_HERE',$id).Replace('FLUTTER_VERSION_HERE',"$v") | Set-Content README.md -Encoding UTF8
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'Dependency installation failed' }
flutter test
if ($LASTEXITCODE -ne 0) { throw 'Tests failed' }
flutter run

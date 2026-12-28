$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
$sdk="$env:LOCALAPPDATA\Android\Sdk"
$bt="$sdk\build-tools\35.0.0"
$jar="$sdk\platforms\android-35\android.jar"
$env:JAVA_HOME=Split-Path (Split-Path (Get-Command javac.exe).Source)
function CheckBuild { if($LASTEXITCODE -ne 0){throw "Build failed $LASTEXITCODE"} }
New-Item -ItemType Directory -Force build,build/classes | Out-Null
New-Item -ItemType Directory -Force build\flat | Out-Null
$resbt="$pwd\android-14"
if(!(Test-Path $resbt)){$resbt="$sdk\build-tools\34.0.0"}
& "$resbt\aapt2.exe" compile app\res\drawable-nodpi\icon.png -o build\flat
CheckBuild
& "$resbt\aapt2.exe" link -o build\app.apk -I $jar --manifest app\AndroidManifest.xml  build\flat\drawable-nodpi_icon.png.flat
CheckBuild
javac -encoding UTF-8 -source 8 -target 8 -Xlint:-options -classpath $jar -d build/classes app/Main.java
CheckBuild
jar cf build/code.jar -C build/classes .
CheckBuild
& "$bt\d8.bat" --release --min-api 23 --lib $jar --output build build/code.jar
CheckBuild
jar u0f build/app.apk -C build classes.dex -C app assets
CheckBuild
& "$resbt\zipalign.exe" -f 4 build/app.apk build/aligned.apk
CheckBuild
if(!(Test-Path signing.p12)){
 $pass=[guid]::NewGuid().ToString('N')
 [IO.File]::WriteAllText("$pwd\key.txt",$pass)
 keytool -genkeypair -keystore signing.p12 -storepass:file key.txt -alias paperwords -keyalg RSA -keysize 3072 -validity 10000 -dname "CN=PaperWords"
 CheckBuild
}
& "$bt\apksigner.bat" sign --ks signing.p12 --ks-pass file:key.txt --out build/PaperWords.apk build/aligned.apk
CheckBuild
& "$bt\apksigner.bat" verify --verbose build/PaperWords.apk
CheckBuild



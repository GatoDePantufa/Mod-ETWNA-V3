@echo off
cd /d "%~dp0"
set "JDK="
for /d %%D in ("%ProgramFiles%\Eclipse Adoptium\jdk-25*") do set "JDK=%%D"
for /d %%D in ("%ProgramFiles%\Java\jdk-25*") do set "JDK=%%D"
for /d %%D in ("%ProgramFiles%\Microsoft\jdk-25*") do set "JDK=%%D"
if not defined JDK goto semjava
set "JAVA_HOME=%JDK%"
echo Usando o Java em: %JAVA_HOME%
echo Testando o acesso ao servidor do Fabric...
curl -f -sS -o nul https://maven.fabricmc.net/net/fabricmc/fabric-loom/net.fabricmc.fabric-loom.gradle.plugin/1.19.7/net.fabricmc.fabric-loom.gradle.plugin-1.19.7.pom
if errorlevel 1 goto semrede
call gradlew.bat build
if errorlevel 1 goto erro
echo.
echo Pronto! O mod esta em build\libs\etwna-V19.jar
pause
exit /b
:semjava
echo JDK 25 nao encontrado.
echo Instale o JDK 25 (x64, .msi) em https://adoptium.net/temurin/releases/?version=25
echo Depois rode este arquivo de novo.
pause
exit /b
:semrede
echo.
echo Nao consegui acessar maven.fabricmc.net. A mensagem do curl acima diz o motivo.
pause
exit /b
:erro
echo.
echo Deu erro. Copie a mensagem acima e mande no chat.
pause

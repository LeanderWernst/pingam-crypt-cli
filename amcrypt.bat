@echo off
setlocal

cd /d "%~dp0"

echo Arbeitsverzeichnis: %CD%
echo.

set /p LIB_DIR=Pfad zum AM WEB-INF\lib oder lib-Ordner [lib]: 
if "%LIB_DIR%"=="" set "LIB_DIR=lib"

set "LIB_CP=.;%LIB_DIR%\*"

set /p MODE=Modus [encrypt/decrypt]: 
if /I not "%MODE%"=="encrypt" if /I not "%MODE%"=="decrypt" goto usage

set /p ENC_KEY=AM Encryption Key: 
if "%ENC_KEY%"=="" goto usage

set /p VALUE=Passwort/Wert: 
if "%VALUE%"=="" goto usage

echo.
java -cp "%LIB_CP%" AmCryptCli %MODE% "%ENC_KEY%" "%VALUE%"

echo.
pause
goto end

:usage
echo.
echo Fehler: Bitte Modus, Encryption Key und Wert angeben.
echo.
pause
exit /b 1

:end
endlocal
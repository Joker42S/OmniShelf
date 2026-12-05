@echo off
setlocal DisableDelayedExpansion

pushd "%~dp0" || exit /b 1

if not exist ".venv\Scripts\activate.bat" goto missing
if not exist ".venv\Scripts\omnishelf.exe" goto missing

call ".venv\Scripts\activate.bat"
if errorlevel 1 goto failed
".venv\Scripts\omnishelf.exe" serve %*
set "server_status=%errorlevel%"
if not "%server_status%"=="0" pause
popd
exit /b %server_status%

:missing
echo OmniShelf is not installed in .venv. Run "uv sync --dev" in the project directory first. 1>&2
:failed
pause
popd
exit /b 1

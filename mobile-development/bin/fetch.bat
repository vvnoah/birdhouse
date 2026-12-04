@echo off
setlocal
rem Downloads programs for Windows into opt\windows.
rem Uses curl.exe, certutil and tar.exe, which come with Windows 11.
rem No admin rights needed. Asks before it downloads anything.

for %%I in ("%~dp0..") do set "ROOT=%%~fI"

rem Pinned version and its SHA256 checksum. Change both together.
set "LLAMA_TAG=b12675"
set "LLAMA_ZIP=llama-%LLAMA_TAG%-bin-win-cpu-x64.zip"
set "LLAMA_SHA256=bc362be03528651701e6218672bb0cbf48b55ba7acad0eb5006449567f4cf821"
set "LLAMA_URL=https://github.com/ggml-org/llama.cpp/releases/download/%LLAMA_TAG%/%LLAMA_ZIP%"
set "LLAMA_DIR=%ROOT%\opt\windows\llama.cpp"
set "ZIP=%ROOT%\downloads\%LLAMA_ZIP%"

if exist "%LLAMA_DIR%\%LLAMA_TAG%.txt" (
  echo llama.cpp %LLAMA_TAG% is already in %LLAMA_DIR%
  goto :end
)

echo This downloads llama.cpp %LLAMA_TAG% for CPU, about 25 MB, to:
echo   %LLAMA_DIR%
choice /c YN /m "Continue"
if errorlevel 2 goto :end

if not exist "%ROOT%\downloads" mkdir "%ROOT%\downloads"
curl.exe -L --fail -o "%ZIP%" "%LLAMA_URL%"
if errorlevel 1 (
  echo Download failed. Nothing was changed in opt.
  goto :end
)

certutil -hashfile "%ZIP%" SHA256 | findstr /i /x "%LLAMA_SHA256%" >nul
if errorlevel 1 (
  echo Checksum does not match. The zip stays in downloads, nothing unpacked.
  goto :end
)

if not exist "%LLAMA_DIR%" mkdir "%LLAMA_DIR%"
tar.exe -xf "%ZIP%" -C "%LLAMA_DIR%"
if errorlevel 1 (
  echo Unpacking failed.
  goto :end
)
echo %LLAMA_URL%> "%LLAMA_DIR%\%LLAMA_TAG%.txt"
echo Done: llama.cpp %LLAMA_TAG% is in %LLAMA_DIR%

:end
pause

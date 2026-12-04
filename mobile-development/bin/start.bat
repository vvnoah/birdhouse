@echo off
rem Opens Git Bash with the tools from this USB stick.
rem Nothing is installed on the PC and no admin rights are needed.

rem ROOT is the folder above bin (Library\Public on the USB).
for %%I in ("%~dp0..") do set "ROOT=%%~fI"

rem HOME on the USB: .gitconfig and .bashrc travel with the stick.
set "HOME=%ROOT%"

rem Git: opt\windows\git, or the older place opt\portablegit.
set "GIT=%ROOT%\opt\windows\git"
if not exist "%GIT%\bin\bash.exe" set "GIT=%ROOT%\opt\portablegit"

set "PATH=%ROOT%\bin;%ROOT%\opt\windows\llama.cpp;%GIT%\cmd;%PATH%"
cd /d "%ROOT%"

if exist "%GIT%\bin\bash.exe" (
  "%GIT%\bin\bash.exe" --login -i
) else (
  echo Git Bash not found in opt\windows\git or opt\portablegit.
  echo Opening cmd instead.
  cmd /k
)

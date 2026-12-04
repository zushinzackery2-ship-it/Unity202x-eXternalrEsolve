@echo off
setlocal
call "D:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" -arch=amd64 >nul
if errorlevel 1 exit /b %errorlevel%
cd /d "%~dp0"
if not exist "..\..\bin" mkdir "..\..\bin"
if not exist obj mkdir obj
cmake -P "%~dp0restore_glm.cmake"
if errorlevel 1 exit /b %errorlevel%
cl /nologo /std:c++17 /EHsc /O2 /W4 /I "..\..\include" /I "obj\glm-1.0.1" /Fo:obj\ /Fe:..\..\bin\unit_test.exe main.cpp
if errorlevel 1 exit /b %errorlevel%
"..\..\bin\unit_test.exe"
exit /b %errorlevel%

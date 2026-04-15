@echo off
setlocal EnableDelayedExpansion

:: Replace Visual Studio 16 2019 with Visual Studio 18 2026 in arguments
set "args=%*"
set "args=!args:Visual Studio 16 2019=Visual Studio 18 2026!"

:: Call the real cmake with modified arguments
"C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe" %args%

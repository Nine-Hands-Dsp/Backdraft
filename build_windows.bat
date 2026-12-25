@echo off
rem Backdraft : compilation locale Windows (CMake + Visual Studio 2022)
rem   build_windows.bat           -> dist\Backdraft.vst3
rem   build_windows.bat install   -> copie aussi dans C:\Program Files\Common Files\VST3 (fenetre administrateur)
setlocal
cd /d "%~dp0"
if not "%CD:~200,1%"=="" echo Attention : chemin tres long (limite Windows de 260 caracteres), rapprochez le dossier de la racine du disque.
if exist build\_deps\juce-subbuild rmdir /s /q build\_deps\juce-subbuild
cmake -B build -G "Visual Studio 17 2022" -A x64 || goto :err
cmake --build build --config Release || goto :err
if exist dist rmdir /s /q dist
mkdir dist
xcopy /e /i /q /y "build\Backdraft_artefacts\Release\VST3\Backdraft.vst3" "dist\Backdraft.vst3" >nul
echo Fini : dist\Backdraft.vst3
if /i "%1"=="install" xcopy /e /i /q /y "dist\Backdraft.vst3" "C:\Program Files\Common Files\VST3\Backdraft.vst3" && echo Installe dans C:\Program Files\Common Files\VST3
exit /b 0
:err
echo Echec de la compilation.
exit /b 1

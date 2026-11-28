@echo off
setlocal
set "GAME=%~dp0"
if not exist "%GAME%BepInEx\plugins" (
  echo [ERROR] 没找到 BepInEx\plugins
  echo 请把本文件放在游戏根目录（里面有 Sprocket.exe 和 BepInEx 文件夹）再运行。
  pause
  exit /b 1
)
echo 正在卸载 SprocketVoice...
echo.
if exist "%GAME%BepInEx\plugins\SprocketVoice.dll" del /f /q "%GAME%BepInEx\plugins\SprocketVoice.dll"
if exist "%GAME%BepInEx\plugins\SprocketVoice" rmdir /s /q "%GAME%BepInEx\plugins\SprocketVoice"
echo [OK] 已删除：
echo     BepInEx\plugins\SprocketVoice.dll
echo     BepInEx\plugins\SprocketVoice\  (整个文件夹)
echo.
echo 游戏原本的文件没有任何改动。
echo 本文件（一键卸载.bat）和 README 可以手动删除。
pause

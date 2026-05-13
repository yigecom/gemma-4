@echo off
REM 上传GGUF文件到GitHub Release
REM 使用前请确保：
REM 1. 已安装 GitHub CLI (https://cli.github.com/)
REM 2. 已在本地登录 GitHub: gh auth login
REM 3. 修改下面的路径和版本号

setlocal enabledelayexpansion

REM 配置文件信息
set FILE_PATH=D:\Gemma4\gemma-4-31b-jang-crack-Q4_K_M.gguf
set RELEASE_TAG=v1.0
set RELEASE_NAME=Gemma-4 31B Model
set RELEASE_DESC=Gemma-4 31B GGUF Model (Q4_K_M quantization)

REM 检查文件是否存在
if not exist "%FILE_PATH%" (
    echo Error: File not found - %FILE_PATH%
    pause
    exit /b 1
)

REM 进入项目目录
cd /d %~dp0

REM 创建Release（如果不存在）
echo Creating release %RELEASE_TAG%...
gh release create %RELEASE_TAG% --title "%RELEASE_NAME%" --notes "%RELEASE_DESC%" --draft 2>nul

REM 上传文件到Release
echo Uploading file: %FILE_PATH%
gh release upload %RELEASE_TAG% "%FILE_PATH%" --clobber

if errorlevel 1 (
    echo Upload failed!
    pause
    exit /b 1
) else (
    echo Upload successful!
    echo Release URL: https://github.com/yigecom/gemma-4/releases/tag/%RELEASE_TAG%
)

pause

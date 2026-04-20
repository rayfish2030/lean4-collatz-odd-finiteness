@echo off
chcp 65001 >nul
echo ============================================================
echo   Lean 4 Proof — GitHub Upload Script
echo   Author: Xinping X. Wang
echo ============================================================
echo.

set /p REPO_URL="请输入 GitHub 远程仓库地址（例如 https://github.com/rayfish2030/lean4-collatz-odd-finiteness.git）: "

if "%REPO_URL%"=="" (
    echo [错误] 未输入仓库地址，退出。
    pause
    exit /b 1
)

echo.
echo [1/6] 初始化 Git 仓库...
git init
if errorlevel 1 goto :error

echo [2/6] 添加所有文件...
git add .
if errorlevel 1 goto :error

echo [3/6] 提交...
git commit -m "Initial formal proof commit by Xinping X. Wang"
if errorlevel 1 goto :error

echo [4/6] 设置主分支为 main...
git branch -M main
if errorlevel 1 goto :error

echo [5/6] 添加远程仓库: %REPO_URL%
git remote add origin %REPO_URL%
if errorlevel 1 goto :error

echo [6/6] 推送到 GitHub...
git push -u origin main
if errorlevel 1 goto :error

echo.
echo ============================================================
echo   上传成功！
echo   仓库地址: %REPO_URL%
echo ============================================================
pause
exit /b 0

:error
echo.
echo [错误] 上一步执行失败，请检查错误信息。
pause
exit /b 1

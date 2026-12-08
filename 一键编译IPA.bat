@echo off
chcp 65001 >nul
title 上帝之眼 - 一键编译 iOS IPA

echo ============================================
echo   上帝之眼 iOS App - 一键编译 IPA
echo ============================================
echo.
echo  本脚本会把工程传到你的 GitHub 仓库，
echo  然后在云端自动编译出 IPA 安装包。
echo  编译完成后到 Actions 页面下载即可。
echo.
echo  前提：已安装 Git，已注册 GitHub 账号，
echo        已在 GitHub 网页创建一个空仓库（不要勾选初始化）。
echo.
echo ============================================
echo.

set /p GHUSER=请输入你的 GitHub 用户名: 
set /p GHREPO=请输入你建的仓库名（默认 godseye-ios）: 
if "%GHREPO%"=="" set GHREPO=godseye-ios

echo.
echo 正在进入工程目录...
cd /d "C:\Users\1\WorkBuddy\2026-12-08-22-11-19\gods-eye-view-ios"
if errorlevel 1 (
  echo 错误：找不到工程目录，脚本已停止。
  pause
  exit /b 1
)

echo 正在初始化 Git 仓库...
git init
git config user.name "iOS Builder"
git config user.email "builder@local"
git add .
git commit -m "iOS sideload build"
git branch -M main

echo 正在关联远程仓库...
git remote remove origin 2>nul
git remote add origin https://github.com/%GHUSER%/%GHREPO%.git

echo.
echo 正在推送到 GitHub（可能需要登录 GitHub）...
git push -u origin main
if errorlevel 1 (
  echo.
  echo 推送失败。常见原因：仓库名/用户名不对，或 GitHub 登录未完成。
  echo 请检查后重新运行本脚本。
  pause
  exit /b 1
)

echo.
echo ============================================
echo  推送成功！现在打开浏览器启动云端编译：
echo.
echo  https://github.com/%GHUSER%/%GHREPO%/actions
echo.
echo  在 Actions 页面点 "Build iOS IPA (for sideload)"，
echo  再点右侧 "Run workflow"，等 5-15 分钟。
echo  完成后在页面底部 Artifacts 下载 GodsEyeView-IPA。
echo ============================================
echo.

start "" "https://github.com/%GHUSER%/%GHREPO%/actions"
pause

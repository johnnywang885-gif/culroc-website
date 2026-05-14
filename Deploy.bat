@echo off
chcp 65001 >nul
echo ========================================================
echo [CULROC 網站部署工具]
echo ========================================================
echo.
echo 目前資料夾: %~dp0
cd /d "%~dp0"

:: 設定 Git 使用者資訊
git config user.email "johnnywang885@gmail.com"
git config user.name "johnnywang885-gif"

:: 重新設定遠端儲存庫網址
echo 正在設定 GitHub 遠端路徑...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/johnnywang885-gif/culroc-website.git

echo.
echo --------------------------------------------------------
echo 重要提示：請確保您已在 GitHub 帳號 (johnnywang885-gif) 下
echo 建立了一個名為 "culroc-website" 的公開儲存庫！
echo --------------------------------------------------------
echo.
echo 正在嘗試上傳到 GitHub...
git branch -M main
git add .
git commit -m "Update website: add category filtering" >nul 2>&1
git push -u origin main --force

echo.
if %errorlevel% equ 0 (
    echo [成功] 網站已上傳！
    echo 網址為: https://johnnywang885-gif.github.io/culroc-website/
) else (
    echo [錯誤] 部署失敗。
    echo 1. 請檢查是否已在 GitHub 建立 'culroc-website' 儲存庫。
    echo 2. 請檢查您的網路連線或 GitHub 登入狀態。
)
pause

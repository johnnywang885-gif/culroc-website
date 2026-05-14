@echo off
chcp 65001 >nul
echo ========================================================
echo 正在準備部署到 GitHub (johnnywang885-gif)...
echo ========================================================
cd /d "%~dp0"

:: 設定 Git 使用者資訊
git config user.email "johnnywang885@gmail.com"
git config user.name "johnnywang885-gif"

:: 檢查並修正 Git 初始化
if not exist .git (
    echo 正在初始化 Git 儲存庫...
    git init >nul
)

:: 設定遠端
git remote remove origin >nul 2>&1
git remote add origin https://github.com/johnnywang885-gif/culroc-website.git

echo.
echo 正在提交變更...
git add .
git commit -m "Auto-deploy via batch script" >nul 2>&1

echo.
echo 正在上傳至 GitHub...
git branch -M main
git push -u origin main --force

echo.
if %errorlevel% equ 0 (
    echo [成功] 網站已成功部署！
    echo 預覽網址: https://johnnywang885-gif.github.io/culroc-website/
) else (
    echo [失敗] 上傳失敗。
    echo 請確認您已手動建立 'culroc-website' 儲存庫，並具備上傳權限。
)
pause

@echo off
if /i not "%~1"=="run" (
  cmd /k ""%~f0" run"
  exit /b
)
chcp 65001 >nul
cd /d "%~dp0"
echo === Сайт ONEsound: публикация на Cloudflare Pages (бесплатно) ===
echo (это окно само не закроется)
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Нет Node.js. Установите командой: winget install OpenJS.NodeJS.LTS
  echo Потом закройте это окно и запустите deploy.bat ещё раз.
  goto :eof
)
echo Шаг 1/4. Проверяю вход в Cloudflare...
call npx --yes wrangler@4 whoami > "%TEMP%\os_whoami.txt" 2>&1
find /i "logged in" "%TEMP%\os_whoami.txt" >nul
if errorlevel 1 (
  echo Откроется браузер: нажмите «Allow».
  call npx --yes wrangler@4 login
)
echo.
echo Шаг 2/4. Проект onesound (если уже есть — ошибку можно игнорировать)...
call npx --yes wrangler@4 pages project create onesound --production-branch=main >nul 2>&1
echo.
echo Шаг 3/4. Загружаю сайт...
call npx --yes wrangler@4 pages deploy site --project-name=onesound --branch=main --commit-dirty=true
if errorlevel 1 (
  echo.
  echo ОШИБКА: пришлите скриншот этого окна.
  goto :eof
)
echo.
echo Шаг 4/4. Узнаю адрес сайта...
call npx --yes wrangler@4 pages project list > "%TEMP%\os_projects.txt" 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0find-url.ps1" "%TEMP%\os_projects.txt" "%~dp0site-url.txt"
goto :eof

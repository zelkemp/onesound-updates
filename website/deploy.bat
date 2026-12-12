@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Сайт ONEsound: публикация на Cloudflare Pages (бесплатно) ===
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Нет Node.js. Установите командой: winget install OpenJS.NodeJS.LTS
  echo Потом закройте это окно и запустите deploy.bat ещё раз.
  goto end
)
echo Шаг 1/3. Вход в Cloudflare: если откроется браузер, нажмите «Allow».
call npx --yes wrangler@4 whoami | find /i "You are logged in" >nul
if errorlevel 1 call npx --yes wrangler@4 login
echo.
echo Шаг 2/3. Создаю проект onesound (если он уже есть, ошибку можно игнорировать)...
call npx --yes wrangler@4 pages project create onesound --production-branch=main
echo.
echo Шаг 3/3. Загружаю сайт...
call npx --yes wrangler@4 pages deploy site --project-name=onesound --branch=main --commit-dirty=true
if errorlevel 1 goto fail
echo.
echo ГОТОВО. Сайт: https://onesound.pages.dev
echo (если Cloudflare выдал другой адрес *.pages.dev, он написан выше — пришлите его в чат)
echo Чтобы обновить сайт потом, просто запустите deploy.bat ещё раз.
goto end
:fail
echo.
echo ОШИБКА: пришлите скриншот этого окна.
:end
echo.
pause

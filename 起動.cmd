@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul 2>&1
title Aoba Library
echo 顧客資料室を準備しています。
if not exist "%~dp0server\index.mjs" goto unpack
if not exist "%~dp0dist\index.html" goto unpack
if not exist "%~dp0dist\assets\*.js" goto unpack
if not defined LOCALAPPDATA goto storage
set "PORT=4282"
set "NODE="
for %%N in (node.exe) do set "NODE=%%~$PATH:N"
if not defined NODE if exist "%ProgramFiles%\nodejs\node.exe" set "NODE=%ProgramFiles%\nodejs\node.exe"
if not defined NODE if exist "%LocalAppData%\Programs\nodejs\node.exe" set "NODE=%LocalAppData%\Programs\nodejs\node.exe"
if not defined NODE goto missing
"%NODE%" -e "const p=process.versions.node.split('.').map(Number);if(p[0]*1000+p[1]<22013)process.exit(1);require('node:sqlite')" >nul 2>&1
if errorlevel 1 goto version
echo 起動するとブラウザーが開きます。この画面は閉じずにお使いください。
echo 終了するときは Ctrl+C を押します。
"%NODE%" --disable-warning=ExperimentalWarning "%~dp0server\index.mjs" --open
if errorlevel 1 goto servererror
exit /b 0
:unpack
echo [W01] ZIPを右クリックして「すべて展開」を選び、展開先で Start.cmd を開いてください。
echo server と dist のフォルダーも必要です。
goto failed
:missing
echo [W02] Node.js が見つかりません。
goto runtime
:version
echo [W03] この Node.js では起動できません。現在のバージョンを表示します。
"%NODE%" -v
:runtime
echo 実行環境を同梱したセットアップ版を利用できます。
echo https://github.com/ozaki0930/aoba-library-windows/releases/latest
echo このZIP版を使う場合は Node.js 22.13 以上の LTS 版を入れてください。
echo https://nodejs.org/ja/download
goto failed
:storage
echo [W04] Windows のユーザー保存先が見つかりません。通常のユーザーで開いてください。
goto failed
:servererror
echo [W05] 起動に失敗しました。上に表示されたエラーを確認してください。
echo 以前の顧客資料室が起動中の場合はそちらを終了してから開き直してください。
:failed
echo.
echo キーを押すとこの画面を閉じます。
pause >nul
exit /b 1

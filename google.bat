@echo off
title Google.bat Windows Extension
setlocal enabledelayedexpansion

:: --- POP-UP 1: Info ---
set "line1=WARNING! This application is Virus Free."
set "line2=Please make sure you have a browser installed."
set "line3=PERINGATAN! Aplikasi ini bebas virus."
set "line4=Pastikan anda mempunyai peramban (browser)."

echo msgbox "%line1%" ^& vbCrLf ^& "%line2%" ^& vbCrLf ^& vbCrLf ^& "%line3%" ^& vbCrLf ^& "%line4%", 0+48, "Information" > %temp%\p1.vbs
wscript //nologo %temp%\p1.vbs & del %temp%\p1.vbs

:: --- POP-UP 2: Disclaimer ---
echo res = msgbox("Do you want to run this program?" ^& vbCrLf ^& "Apakah anda ingin menjalankan program ini?", 4+48, "Disclaimer!") > %temp%\p2.vbs
echo wscript.quit(res) >> %temp%\p2.vbs
wscript //nologo %temp%\p2.vbs
if %errorlevel% neq 6 del %temp%\p2.vbs & exit
del %temp%\p2.vbs

:: --- POP-UP 3: Search vs Lucky ---
set "q1=Click Yes For Search And Click No If You Feeling lucky"
set "q2=Klik Yes Untuk Mencari Dan Klik No Jika Anda Merasa Beruntung"
echo res = msgbox("%q1%" ^& vbCrLf ^& "%q2%", 4+32, "Search Or Lucky?") > %temp%\p3.vbs
echo wscript.quit(res) >> %temp%\p3.vbs
wscript //nologo %temp%\p3.vbs
set "choice=%errorlevel%"
del %temp%\p3.vbs

if %choice% == 7 (
    start https://doodles.google/
    exit
)

:: --- CMD SEARCH ---
cls
color b
echo =========================================
echo       GOOGLE.BAT WINDOWS EXTENSION
echo =========================================
echo.
echo Search here/Cari disini (e.g. youtube.com or recipe):
set /p query=

if "%query%"=="" exit

:: --- LOGIKA PINTAR UNTUK URL ---
:: Cek apakah mengandung protokol http
set "isURL=0"
if "%query:~0,4%"=="http" set "isURL=1"

:: Cek apakah mengandung domain populer (biar youtube.com langsung buka)
echo %query% | findstr /i ".com .net .org .id .io" >nul
if %errorlevel% == 0 set "isURL=1"

if "%isURL%"=="1" (
    :: Jika tidak ada http di depan, tambahkan secara otomatis
    if not "%query:~0,4%"=="http" (
        start "" "https://%query%"
    ) else (
        start "" "%query%"
    )
) else (
    :: Jika hanya kata biasa, cari di Google
    set "query=%query: =+%"
    start "" "https://www.google.com/search?q=!query!"
)
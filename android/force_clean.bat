@echo off
echo ==========================================
echo       LIMPIEZA NUCLEAR DE ENTORNO
echo ==========================================
echo.

echo 1. Matando TODOS los procesos relacionados...
echo    (Java, Node, ADB, Gradle)
taskkill /F /IM java.exe /T 2>NUL
taskkill /F /IM javaw.exe /T 2>NUL
taskkill /F /IM adb.exe /T 2>NUL
taskkill /F /IM node.exe /T 2>NUL
taskkill /F /IM gradle.exe /T 2>NUL
echo    - Procesos terminados.
echo.

echo 2. Eliminando caches del proyecto...
if exist android\.gradle (
    rmdir /s /q android\.gradle
    echo    - android/.gradle eliminado
)
if exist android\build (
    rmdir /s /q android\build
    echo    - android/build eliminado
)
if exist android\app\build (
    rmdir /s /q android\app\build
    echo    - android/app/build eliminado
)
echo.

echo 3. Intentando desbloquear cache GLOBAL...
REM Esto es critico para el error "Journal Locked"
if exist "%USERPROFILE%\.gradle\caches\journal-1\journal-1.lock" (
    del /F /Q "%USERPROFILE%\.gradle\caches\journal-1\journal-1.lock"
    echo    - Lock global eliminado (journal-1.lock)
)
if exist "%USERPROFILE%\.gradle\daemon" (
    echo    - Limpiando daemons antiguos...
    rmdir /s /q "%USERPROFILE%\.gradle\daemon"
)

echo.
echo 4. Regenerando entorno (Clean)...
cd android
call gradlew.bat clean --no-daemon
cd ..

echo.
echo ==========================================
echo PROCESO COMPLETADO.
echo 1. Cierra TODAS las terminales.
echo 2. Ejecuta: npm run build:apk:debug
echo ==========================================
pause

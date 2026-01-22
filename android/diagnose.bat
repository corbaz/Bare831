@echo off
echo ==========================================
echo       DIAGNOSTICO DE ENTORNO ANDROID
echo ==========================================
echo.
echo 1. Verificando JAVA_HOME...
if "%JAVA_HOME%"=="" (
    echo [ERROR] JAVA_HOME no esta definido.
    echo Por favor instala JDK 17 o superior y configura la variable de entorno JAVA_HOME.
) else (
    echo JAVA_HOME = %JAVA_HOME%
)
echo.

echo 2. Verificando version de Java...
java -version
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo ejecutar 'java'. Verifica que este en tu PATH.
)
echo.

echo 3. Probando Gradle Wrapper...
if exist gradlew.bat (
    call gradlew.bat --version
) else (
    echo [ERROR] No se encuentra gradlew.bat en el directorio actual (%CD%)
)

echo.
echo ==========================================
echo Diagnostico finalizado.
echo Si viste errores arriba, necesitas corregirlos antes de ejecutar los scripts.
echo ==========================================
pause

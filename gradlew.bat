@echo off
set DIR=%~dp0
set WRAPPER_JAR=%DIR%gradle\wrapper\gradle-wrapper.jar
if not exist "%WRAPPER_JAR%" (
  echo Gradle wrapper JAR not found. Run "gradle wrapper --gradle-version 8.10.2" once or use GitHub Actions workflow.
  exit /b 1
)
java -jar "%WRAPPER_JAR%" %*

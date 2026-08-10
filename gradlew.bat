@ECHO OFF
SET DIR=%~dp0
SET APP_HOME=%DIR%
IF "%JAVA_HOME%"=="" GOTO noJavaHome
SET JAVA_EXE=%JAVA_HOME%\bin\java.exe
GOTO run
:noJavaHome
SET JAVA_EXE=java.exe
:run
"%JAVA_EXE%" -version >NUL 2>&1
IF ERRORLEVEL 1 GOTO noJava
"%JAVA_EXE%" -classpath "%APP_HOME%\gradle\wrapper\gradle-wrapper.jar" org.gradle.wrapper.GradleWrapperMain %*
GOTO end
:noJava
ECHO ERROR: JAVA_HOME is not set and no java command was found.
EXIT /B 1
:end

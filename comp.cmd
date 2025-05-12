@echo off
mvn clean && mvn install -X && mvn package
echo Proceso completado.
pause
REM mvn dependency:purge-local-repository
REM mvn dependency:resolve
REM mvn clean
REM mvn install -X
REM mvn package
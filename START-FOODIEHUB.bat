@echo off
title FoodieHub Server (Tomcat 10.1)
set "JAVA_HOME=C:\Program Files\Java\jdk-25.0.5.1"
set "CATALINA_HOME=C:\Users\AYUSH SHARMA\.gemini\antigravity\scratch\apache-tomcat-10.1.63"

echo =====================================================
echo   Starting FoodieHub on Apache Tomcat 10.1...
echo   Website URL: http://localhost:8080/foodiehub/
echo =====================================================
copy /Y "%~dp0target\foodiehub.war" "%CATALINA_HOME%\webapps\foodiehub.war" >nul
call "%CATALINA_HOME%\bin\startup.bat"
timeout /t 5 /nobreak >nul
start "" "http://localhost:8080/foodiehub/"

@echo off
echo =========================================
echo 菜谱分享系统 - 快速启动
echo =========================================
echo.

cd /d "%~dp0"

echo 正在启动，请稍候...
echo.

REM 确保Maven使用正确编码
set MAVEN_OPTS=-Dfile.encoding=UTF-8

REM 直接启动Tomcat插件
call mvn tomcat7:run -Dmaven.tomcat.port=8082

echo.
echo 如果看到错误，请检查：
echo 1. MySQL是否已启动
echo 2. 数据库recipe_db是否已创建
echo 3. 端口8082是否被占用
echo.
pause
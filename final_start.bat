@echo off
echo =========================================
echo 菜谱分享系统 - 最终启动脚本
echo =========================================
echo.

cd /d "%~dp0"

echo [1] 清理并编译项目...
call mvn clean compile
if %errorlevel% neq 0 (
    echo 编译失败
    pause
    exit /b 1
)

echo.
echo [2] 复制资源到目标目录...
if not exist target\classes\web (
    mkdir target\classes\web
)
xcopy web\*.* target\classes\web\ /E /I /Y
xcopy target\classes target\classes\web\WEB-INF\classes /E /I /Y

echo.
echo [3] 启动Tomcat服务器...
echo 访问地址: http://localhost:8888/MyDemo34_5/
echo.
echo 按 Ctrl+C 停止服务器
echo.

call mvn tomcat7:run -Dmaven.tomcat.port=8888
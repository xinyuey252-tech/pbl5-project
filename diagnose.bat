@echo off
echo =========================================
echo 菜谱分享系统 - 环境诊断工具
echo =========================================
echo.

echo [1] 检查Java环境...
java -version
if %errorlevel% neq 0 (
    echo 错误：未找到Java，请确保已安装JDK 8或更高版本
) else (
    echo Java环境正常
)
echo.

echo [2] 检查Maven环境...
call mvn -version
if %errorlevel% neq 0 (
    echo 错误：未找到Maven，请确保已安装Maven 3.6或更高版本
) else (
    echo Maven环境正常
)
echo.

echo [3] 检查端口占用情况...
netstat -ano | findstr :8080
netstat -ano | findstr :8081
echo.

echo [4] 检查MySQL连接...
echo 请确保MySQL服务正在运行，并且已创建recipe_db数据库
echo 测试连接命令（请在MySQL命令行中执行）：
echo USE recipe_db;
echo SHOW TABLES;
echo.

echo [5] 项目编译测试...
call mvn clean compile
if %errorlevel% neq 0 (
    echo 编译失败，请检查代码或依赖
) else (
    echo 编译成功
)
echo.

echo 诊断完成！
pause
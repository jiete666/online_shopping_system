@echo off

echo 开始初始化数据库...

rem 创建数据库
mysql -u root -p1234 -e "CREATE DATABASE IF NOT EXISTS online_shopping_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

if %errorlevel% neq 0 (
    echo 创建数据库失败！
    pause
    exit /b 1
)

echo 数据库创建成功

rem 执行SQL脚本创建表结构
mysql -u root -p1234 online_shopping_db < db_schema.sql

if %errorlevel% neq 0 (
    echo 创建表结构失败！
    pause
    exit /b 1
)

echo 表结构创建成功

echo 数据库初始化完成！
pause
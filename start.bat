@echo off
chcp 65001 >nul
title Minecraft 服务端启动器
setlocal enabledelayedexpansion

echo ============================================
echo    Minecraft 服务端启动器
echo ============================================
echo.

java -version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未检测到 Java！请先安装 Java 17 或更高版本。
    pause
    exit /b 1
)


set "SERVER_TYPE=UNKNOWN"
set "SERVER_JAR="
set "FORGE_VERSION="

for %%f in (fabric-server-mc.*-loader.*-launcher.*.jar) do (
    set "SERVER_JAR=%%f"
    set "SERVER_TYPE=FABRIC"
    goto :found_server
)

if exist "fabric-server-launch.jar" (
    set "SERVER_JAR=fabric-server-launch.jar"
    set "SERVER_TYPE=FABRIC_LEGACY"
    echo [警告] 检测到旧版 Fabric 服务端，建议升级到新版。
    goto :found_server
)

if exist "libraries" (
    for /r "libraries" %%f in (forge-*-server.jar) do (
        set "FORGE_JAR_PATH=%%f"
        set "SERVER_TYPE=FORGE"

        for %%a in ("%%~dpf.") do (
            set "FORGE_VERSION=%%~na"
        )
        goto :found_server
    )
    
    if exist "run.bat" (
        :: 检查是否包含 forge 字样来确定是 Forge 而非其他
        findstr /i "forge" "run.bat" >nul && (
            set "SERVER_TYPE=FORGE_NO_JAR"
            goto :found_server
        )
    )
)

echo [错误] 未找到任何服务端文件！
echo [提示] 请确保目录中包含以下文件之一：
echo        - fabric-server-mc.1.21.x-loader.x.x.x-launcher.x.x.x.jar ^(Fabric新版^)
echo        - fabric-server-launch.jar ^(Fabric旧版^)
echo        - libraries/net/minecraftforge/forge/xxx/forge-xxx-server.jar ^(Forge^)
pause
exit /b 1

:found_server
echo [信息] 检测到服务端类型: %SERVER_TYPE%
if "%SERVER_TYPE%"=="FORGE" (
    echo [信息] Forge 版本: %FORGE_VERSION%
    echo [信息] Forge 路径: %FORGE_JAR_PATH%
) else if "%SERVER_TYPE%"=="FABRIC" (
    echo [信息] 检测到服务端文件: %SERVER_JAR%
) else if "%SERVER_TYPE%"=="FABRIC_LEGACY" (
    echo [信息] 检测到旧版 Fabric: %SERVER_JAR%
) else if "%SERVER_TYPE%"=="FORGE_NO_JAR" (
    echo [警告] 检测到 Forge 但未找到具体 jar 文件，将尝试使用 run.bat 逻辑
)
echo.

set /p minMem=请输入最小内存（单位 GB，回车默认 2）: 
set /p maxMem=请输入最大内存（单位 GB，回车默认 4）: 
if "%minMem%"=="" set minMem=2
if "%maxMem%"=="" set maxMem=4


echo %minMem%|findstr "^[0-9]*$" >nul || set minMem=2
echo %maxMem%|findstr "^[0-9]*$" >nul || set maxMem=4


if %minMem% gtr %maxMem% (
    set "temp=%minMem%"
    set "minMem=%maxMem%"
    set "maxMem=%temp%"
    echo [提示] 已自动交换最小/最大内存值
)

set /a minMB=minMem*1024
set /a maxMB=maxMem*1024

echo.
echo [信息] 启动参数: -Xms%minMem%G -Xmx%maxMem%G
echo [信息] 编码: UTF-8

if "%SERVER_TYPE%"=="FABRIC" goto :start_fabric
if "%SERVER_TYPE%"=="FABRIC_LEGACY" goto :start_fabric_legacy
if "%SERVER_TYPE%"=="FORGE" goto :start_forge
if "%SERVER_TYPE%"=="FORGE_NO_JAR" goto :start_forge_fallback
goto :error_unknown_type

:start_fabric
echo [信息] 正在启动 Fabric 服务端...
echo.

）
if not exist "server.jar" (
    echo [警告] 未找到 server.jar，这可能是一个独立的 Fabric 启动器。
    echo [提示] 如果是首次运行，请确保已正确安装 Fabric 服务端。
    echo.
)

java -Xms%minMB%m -Xmx%maxMB%m ^
     -Dfile.encoding=UTF-8 ^
     -Dstdout.encoding=UTF-8 ^
     -Dstderr.encoding=UTF-8 ^
     -Duser.country=CN ^
     -Duser.language=zh ^
     -jar %SERVER_JAR% nogui

goto :server_stopped


:start_fabric_legacy
echo [信息] 正在启动旧版 Fabric 服务端...
echo.


if not exist "server.jar" (
    echo [警告] 未找到 server.jar，这可能是一个独立的 Fabric 启动器。
    echo [提示] 如果是首次运行，请确保已正确安装 Fabric 服务端。
    echo.
)

java -Xms%minMB%m -Xmx%maxMB%m ^
     -Dfile.encoding=UTF-8 ^
     -Dstdout.encoding=UTF-8 ^
     -Dstderr.encoding=UTF-8 ^
     -Duser.country=CN ^
     -Duser.language=zh ^
     -jar %SERVER_JAR% nogui

goto :server_stopped


:start_forge
echo [信息] 正在启动 Forge 服务端...
echo.




set "FORGE_DIR=%FORGE_JAR_PATH%"
for %%i in ("%FORGE_JAR_PATH%") do set "FORGE_DIR=%%~dpi"


set "ARGS_FILE=%FORGE_DIR%win_args.txt"


set "ARGS_FILE=%ARGS_FILE:\=/%"

echo [调试] JAR路径: %FORGE_JAR_PATH%
echo [调试] 参数文件路径: %ARGS_FILE%


if not exist "%ARGS_FILE%" (
    echo [错误] 未找到 Forge 参数文件: %ARGS_FILE%
    echo [提示] 请确保 Forge 安装完整，该文件应该与 forge-*-server.jar 在同一目录。
    pause
    exit /b 1
)


echo -Xms%minMB%m > user_jvm_args.txt
echo -Xmx%maxMB%m >> user_jvm_args.txt
echo -Dfile.encoding=UTF-8 >> user_jvm_args.txt
echo -Duser.country=CN >> user_jvm_args.txt
echo -Duser.language=zh >> user_jvm_args.txt

echo [调试] 正在执行: java @user_jvm_args.txt @%ARGS_FILE% nogui


java @user_jvm_args.txt @%ARGS_FILE% nogui


del user_jvm_args.txt >nul 2>&1

goto :server_stopped

:start_forge_fallback
echo [信息] 尝试通过 Forge 官方脚本启动...
echo.


if exist "run.bat" (
    for /f "tokens=*" %%a in ('findstr /r "@libraries.*win_args.txt" run.bat') do (
        set "FORGE_ARGS_LINE=%%a"
        goto :parse_forge_args
    )
)


for /f "tokens=2 delims=@" %%a in ("@user_jvm_args.txt %FORGE_ARGS_LINE%") do (
    set "ARGS_FILE=%%a"
    set "ARGS_FILE=!ARGS_FILE: =!"
)


echo -Xms%minMB%m > user_jvm_args.txt
echo -Xmx%maxMB%m >> user_jvm_args.txt
echo -Dfile.encoding=UTF-8 >> user_jvm_args.txt


java @user_jvm_args.txt @%ARGS_FILE% nogui


del user_jvm_args.txt >nul 2>&1

goto :server_stopped


:error_unknown_type
echo [错误] 未知的服务端类型: %SERVER_TYPE%
pause
exit /b 1


:server_stopped
echo.
echo [信息] 服务端已停止，按任意键退出，如果非正常关闭，请将该终端输出的日志导出，以供赛博医生诊断
pause >nul
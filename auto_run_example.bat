@echo off

REM 规则1: 检查当前目录下是否存在run.bat，如果存在则直接执行
if exist run.bat (
    echo 找到run.bat文件，正在执行...
    call run.bat
    goto :end
)

REM 规则2: 扫描所有硬盘分区根目录，查找以"LuckyFishPythonEmbed"作为开头的目录
set "ENV_PATH="
for %%d in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist "%%d:\" (
        pushd "%%d:\"
        for /d %%f in (LuckyFishPythonEmbed*) do (
            if not defined ENV_PATH (
                set "ENV_PATH=%%d:\%%f\"
                goto :found_env
            )
        )
        popd
    )
)

:found_env

REM 规则3: 如果找到LuckyFishPythonEmbed开头的目录，则生成并执行run.bat
if defined ENV_PATH (
    echo 找到LuckyFishPythonEmbed目录: %ENV_PATH%
    echo 正在生成run.bat文件...
    
    REM 使用直接模板生成run.bat文件
    (echo @echo off
     echo set ENV_PATH=%ENV_PATH%
     echo call %ENV_PATH%environment.bat
     echo echo "环境变量已设置"
     echo.
     echo @REM 继续执行其他脚本
     echo @REM 如 call ./app/run_web.bat
    ) > run.bat
    
    echo run.bat文件生成成功！
    echo 正在执行run.bat...
    call run.bat
    goto :end
)

REM 规则4: 如果没有找到LuckyFishPythonEmbed目录，则提示用户
if not defined ENV_PATH (
    echo 错误：未找到以LuckyFishPythonEmbed开头的目录！
    echo 请检查是否正确设置了Python环境路径。
    pause
)

:end
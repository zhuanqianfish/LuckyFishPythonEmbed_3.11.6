@echo off

set ENV_DIR=%~dp0

set PATH=%ENV_DIR%git\bin;%ENV_DIR%python;%ENV_DIR%python\Scripts;%PATH%
set PY_LIBS=%ENV_DIR%python\Scripts\Lib;%ENV_DIR%python\Scripts\Lib\site-packages
set PY_PIP=%ENV_DIR%python\Scripts
set SKIP_VENV=1
set PIP_INSTALLER_LOCATION=%ENV_DIR%python\get-pip.py
set TRANSFORMERS_CACHE=%ENV_DIR%transformers-cache

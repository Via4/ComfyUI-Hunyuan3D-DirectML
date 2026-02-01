@echo off
setlocal

set "VENV_DIR=%~dp0venv_directml"
set "PYTHON=%VENV_DIR%\Scripts\python.exe"

if not exist "%PYTHON%" (
    echo [ERREUR] L'environnement venv_directml est introuvable. Lancez ^"py -3.10 -m venv venv_directml^" puis réinstallez les dépendances.
    exit /b 1
)

call "%VENV_DIR%\Scripts\activate.bat"

set PYTORCH_DIRECTML=1
set CUDA_VISIBLE_DEVICES=-1

echo [INFO] Mise à jour de pip...
"%PYTHON%" -m pip install --upgrade pip >nul

echo [INFO] Vérification des dépendances ComfyUI...
"%PYTHON%" -m pip install -r ComfyUI\requirements.txt --quiet

echo [INFO] Démarrage de ComfyUI avec DirectML...
"%PYTHON%" ComfyUI\main.py --windows-standalone-build --directml %*

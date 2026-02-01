@echo off
setlocal

:: Configuration de l'environnement Python
set PYTHON=python_embeded\python.exe
set PYTHONPATH=python_embeded\;python_embeded\Scripts\;python_embeded\Lib\site-packages\
set PATH=python_embeded\;python_embeded\Scripts\;%PATH%

:: Désactiver CUDA et optimiser pour le CPU
set CUDA_VISIBLE_DEVICES=-1
set PYTORCH_ENABLE_MPS_FALLBACK=1
set PYTORCH_MPS_HIGH_WATERMARK_RATIO=0.0

:: Mettre à jour pip et installer les dépendances
echo Mise à jour de pip...
%PYTHON% -m pip install --upgrade pip

echo Installation de PyTorch pour CPU...
%PYTHON% -m pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

echo Installation des dépendances de ComfyUI...
%PYTHON% -m pip install -r ComfyUI\requirements.txt --ignore-installed

:: Démarrer ComfyUI avec des paramètres optimisés pour le CPU
echo Démarrage de ComfyUI en mode CPU...
set PYTHONPATH=ComfyUI;%PYTHONPATH%
%PYTHON% ComfyUI\main.py --windows-standalone-build --cpu --dont-print-server

pause

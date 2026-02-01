@echo off
set PYTHON=python_embeded\python.exe
set PYTHONPATH=python_embeded\;python_embeded\Scripts\;python_embeded\Lib\site-packages\
set PATH=python_embeded\;python_embeded\Scripts\;%PATH%

:: Désactiver CUDA et optimiser pour le CPU
set CUDA_VISIBLE_DEVICES=-1
set PYTORCH_ENABLE_MPS_FALLBACK=1
set PYTORCH_MPS_HIGH_WATERMARK_RATIO=0.0

:: Mettre à jour pip et installer les dépendances
%PYTHON% -m pip install --upgrade pip
%PYTHON% -m pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
%PYTHON% -m pip install -r ComfyUI\requirements.txt

:: Démarrer ComfyUI avec des paramètres optimisés pour le CPU
set PYTHONPATH=ComfyUI;%PYTHONPATH%
%PYTHON% ComfyUI\main.py --windows-standalone-build --cpu
pause

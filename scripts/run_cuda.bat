@echo off
set PYTHON=python_embeded\python.exe
set PYTHONPATH=python_embeded\;python_embeded\Scripts\;python_embeded\Lib\site-packages\
set PATH=python_embeded\;python_embeded\Scripts\;%PATH%

%PYTHON% -m pip install --upgrade pip
%PYTHON% -m pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
%PYTHON% -m pip install -r ComfyUI\requirements.txt

set PYTHONPATH=ComfyUI;%PYTHONPATH%
%PYTHON% ComfyUI\main.py --windows-standalone-build

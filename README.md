# Hunyuan3D DirectML Support Package

This folder consolidates the DirectML-focused adaptations completed for running Hunyuan3D 2.1 inside ComfyUI on non-NVIDIA hardware.

## Contents

- `custom_nodes/ComfyUI-Hunyuan3d-2-1/`
  - Full copy of the custom node repository with device/dtype helpers patched for DirectML (key changes in `nodes.py`).
- `configs/`
  - `config.yaml` used for DirectML launches.
  - `requirements.txt` pinning the DirectML-compatible stack (torch-directml, onnxruntime-directml, etc.).
- `scripts/`
  - Launch scripts (`run_directml.bat`, CPU/CUDA variants), diagnostic helpers (`check_cuda.py`, `test_directml.py`).
- `Hunyuan3D_LowVRAM.json`
  - Low VRAM workflow tailored for DirectML execution.

## Key Modifications

1. **Device & dtype handling** (`nodes.py`)
   - Added `_resolve_device_and_dtype()` to funnel DirectML sessions through `privateuseone` or CPU with `float32` tensors instead of CUDA `float16`.
   - Replaced hard `torch.cuda.empty_cache()` calls with a guarded helper.
   - Forced the mesh generation pipeline to run on CPU when CUDA is unavailable, preventing the runtime crash during model `.to()`.

2. **Workflow layout** (`Hunyuan3D_LowVRAM.json`)
   - Single-image entry point for testing the Hunyuan3D mesh generator on constrained memory setups.

## Usage

1. Copy the `custom_nodes` directory into `ComfyUI/custom_nodes/`.
2. Copy `configs/config.yaml` and `configs/requirements.txt` into your `ComfyUI/` folder.
3. Place the contents of `scripts/` at the root of the portable build (optional).
4. Drop `Hunyuan3D_LowVRAM.json` into `ComfyUI/workflows/`.
5. Launch ComfyUI with DirectML (example `run_directml.bat` snippet provided under `scripts/`).
6. Load the workflow in the UI and select the Hunyuan3D checkpoints.

## Notes & Limitations

- DirectML is still unstable with parts of the pipeline; expect slow execution or CPU fallbacks.
- Additional workflows (multi-view, texturing, rigging) were not finalized due to persistent backend limitations.
- Virtual environment used: `venv_directml` (Python 3.10.6, torch 2.4.1+cpu, torch-directml 0.2.5.dev240914, onnxruntime-directml 1.18.1).
- Use this package as a reference when preparing a dedicated Git repository.

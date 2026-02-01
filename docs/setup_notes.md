# Setup Notes

## Environment Summary
- Windows portable installation extracted under `ComfyUI_windows_portable`.
- Virtual environment: `venv_directml` (Python 3.10.6) with `torch-directml` stack.
- DirectML launch script: `run_directml.bat` (see `scripts/`).
- Config overrides: `config.yaml` enables DirectML backend and low VRAM options.

## Key Files
- `custom_nodes/ComfyUI-Hunyuan3d-2-1/nodes.py`: contains DirectML patches (`_resolve_device_and_dtype`, `_empty_cuda_cache`, CPU fallback).
- `configs/requirements.txt`: pinned dependencies compatible with DirectML.
- `Hunyuan3D_LowVRAM.json`: workflow entry point for mesh generation tests.

## Known Issues
- DirectML backend remains unstable; mesh pipeline ultimately falls back to CPU, leading to long runtimes.
- Workflow stalls beyond 0% progress; root cause traced to DirectML limitations when moving large modules (`conditioner`) to privateuseone device.

## Suggested Next Steps
1. Consider migrating to CPU-only workflow or alternative backends (e.g., OpenVINO, ROCm) when available.
2. Revisit multi-view, texturing, rigging workflows once a stable backend is confirmed.
3. Use the saved scripts/configs as baseline for future iterations or Git repository initialization.

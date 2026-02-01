# Hunyuan3D Model Assets

The original checkpoints remain external due to their size. Use the references below to recreate the local `Hunyuan3D-2.1` folder when needed.

| Component | Approx. Size | Source | Notes |
|-----------|--------------|--------|-------|
| `hunyuan3d-dit-v2-1/model.fp16.ckpt` | ~6.86 GB | https://huggingface.co/tencent/Hunyuan3D-2.1/blob/main/hunyuan3d-dit-v2-1/model.fp16.ckpt | Diffusion backbone weights |
| `hunyuan3d-dit-v2-1/config.yaml` | 2 KB | https://huggingface.co/tencent/Hunyuan3D-2.1/blob/main/hunyuan3d-dit-v2-1/config.yaml | Configuration for DiT |
| `hunyuan3d-paintpbr-v2-1/unet/diffusion_pytorch_model.bin` | ~3.65 GB | https://huggingface.co/tencent/Hunyuan3D-2.1/blob/main/hunyuan3d-paintpbr-v2-1/unet/diffusion_pytorch_model.bin | UNet for paint/texturing |
| `hunyuan3d-paintpbr-v2-1/vae/diffusion_pytorch_model.bin` | ~0.31 GB | https://huggingface.co/tencent/Hunyuan3D-2.1/blob/main/hunyuan3d-paintpbr-v2-1/vae/diffusion_pytorch_model.bin | VAE for paint/texturing |
| `hunyuan3d-vae-v2-1/model.fp16.ckpt` | ~0.61 GB | https://huggingface.co/tencent/Hunyuan3D-2.1/blob/main/hunyuan3d-vae-v2-1/model.fp16.ckpt | 3D VAE checkpoint |

> Tip: download using `huggingface-cli` or `git lfs` to preserve structure:
>
> ```bash
> huggingface-cli download tencent/Hunyuan3D-2.1 hunyuan3d-dit-v2-1/model.fp16.ckpt --local-dir hunyuan3d-dit-v2-1
> ```

Checksum validation is recommended (example using PowerShell):

```powershell
Get-FileHash -Algorithm SHA256 .\hunyuan3d-dit-v2-1\model.fp16.ckpt
```

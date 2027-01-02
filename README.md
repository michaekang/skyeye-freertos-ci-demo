# skyeye-freertos-ci-demo

GitHub Actions CI that clones upstream [FreeRTOS](https://github.com/FreeRTOS/FreeRTOS) and cross-builds an existing **Cortex-M GCC MPS2 QEMU** demo—intended as a stepping stone toward [SkyEye](https://github.com/SkyEyeOSS/skyeye) ISS integration.

## Related demo repositories

| RTOS | Repository |
|------|------------|
| FreeRTOS | [michaekang/skyeye-freertos-ci-demo](https://github.com/michaekang/skyeye-freertos-ci-demo) |
| Zephyr | [michaekang/skyeye-zephyr-ci-demo](https://github.com/michaekang/skyeye-zephyr-ci-demo) |
| Apache NuttX | [michaekang/skyeye-nuttx-ci-demo](https://github.com/michaekang/skyeye-nuttx-ci-demo) |
| Eclipse ThreadX | [michaekang/skyeye-threadx-ci-demo](https://github.com/michaekang/skyeye-threadx-ci-demo) |
| RT-Thread | [michaekang/skyeye-rtthread-ci-demo](https://github.com/michaekang/skyeye-rtthread-ci-demo) |

## Official demos (CI script)

| File | Role |
|------|------|
| `ci/official-demo.env` | Default demo `CORTEX_MPU_M3_MPS2_QEMU_GCC` when `FREERTOS_DEMO_DIR` is unset |
| `ci/demo-profiles.sh` | QEMU-friendly BSPs: Makefile path + toolchain per demo folder |
| `ci/build-official-demo.sh` | Clone [FreeRTOS/FreeRTOS](https://github.com/FreeRTOS/FreeRTOS) and `make` the selected demo |

GitHub Actions builds **four** upstream QEMU demos in parallel (ARM MPS2 Cortex-M3 and RISC-V `virt`). To build one BSP locally:

```bash
FREERTOS_DEMO_DIR=CORTEX_MPS2_QEMU_IAR_GCC bash ci/build-official-demo.sh
```

| `FREERTOS_DEMO_DIR` | Target | Toolchain |
|---------------------|--------|-----------|
| `CORTEX_MPU_M3_MPS2_QEMU_GCC` | ARM Cortex-M3 MPS2 (MPU demo) | `arm-none-eabi-gcc` |
| `CORTEX_MPS2_QEMU_IAR_GCC` | ARM Cortex-M3 MPS2 | `arm-none-eabi-gcc` |
| `RISC-V-Qemu-virt_GCC` | QEMU `virt` machine | `riscv64-unknown-elf-gcc` |
| `RISC-V_RV32_QEMU_VIRT_GCC` | QEMU `virt` RV32 | `riscv64-unknown-elf-gcc` |

## Workflows

- `.github/workflows/main.yml` — smoke checkout (SkyEye integration placeholder)
- `.github/workflows/freertos-ci.yml` — runs `ci/build-official-demo.sh`
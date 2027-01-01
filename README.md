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

## Official demo (CI script)

| File | Role |
|------|------|
| `ci/official-demo.env` | Upstream demo path `CORTEX_MPU_M3_MPS2_QEMU_GCC` |
| `ci/build-official-demo.sh` | Clone [FreeRTOS/FreeRTOS](https://github.com/FreeRTOS/FreeRTOS) and `make` the demo |

## Workflows

- `.github/workflows/main.yml` — smoke checkout (SkyEye integration placeholder)
- `.github/workflows/freertos-ci.yml` — runs `ci/build-official-demo.sh`
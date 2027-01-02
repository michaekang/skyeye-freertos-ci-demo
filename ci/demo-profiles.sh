# Demo → toolchain and Makefile location (sourced by ci/build-official-demo.sh).
# OFFICIAL_DEMO_DIR must be set before calling demo_profile_fields.

demo_profile_fields() {
  DEMO_SUBMODULES=()
  DEMO_MAKE_EXTRA=""
  case "${OFFICIAL_DEMO_DIR}" in
    CORTEX_MPU_M3_MPS2_QEMU_GCC)
      DEMO_MAKE_SUBDIR="."
      DEMO_GCC_PREFIX="arm-none-eabi"
      ;;
    CORTEX_MPS2_QEMU_IAR_GCC)
      DEMO_MAKE_SUBDIR="build/gcc"
      DEMO_GCC_PREFIX="arm-none-eabi"
      DEMO_SUBMODULES+=(FreeRTOS-Plus/Source/FreeRTOS-Plus-Trace)
      ;;
    RISC-V-Qemu-virt_GCC)
      DEMO_MAKE_SUBDIR="."
      DEMO_GCC_PREFIX="riscv64-unknown-elf"
      # Ubuntu gcc-riscv64-unknown-elf is built --without-newlib; use picolibc.
      DEMO_MAKE_EXTRA="PICOLIBC=1"
      ;;
    RISC-V_RV32_QEMU_VIRT_GCC)
      DEMO_MAKE_SUBDIR="build/gcc"
      DEMO_GCC_PREFIX="riscv64-unknown-elf"
      DEMO_MAKE_EXTRA="PICOLIBC=1"
      ;;
    *)
      echo "Unsupported FreeRTOS demo/BSP: ${OFFICIAL_DEMO_DIR}" >&2
      echo "Known QEMU-friendly demos: CORTEX_MPU_M3_MPS2_QEMU_GCC, CORTEX_MPS2_QEMU_IAR_GCC," >&2
      echo "  RISC-V-Qemu-virt_GCC, RISC-V_RV32_QEMU_VIRT_GCC" >&2
      return 1
      ;;
  esac
}
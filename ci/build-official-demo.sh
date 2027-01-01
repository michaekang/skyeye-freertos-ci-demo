#!/usr/bin/env bash
# Build the upstream FreeRTOS QEMU/MPS2 GCC demo. Used by GitHub Actions and local CI.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=ci/official-demo.env
source "${ROOT}/ci/official-demo.env"

FREERTOS_ROOT="${ROOT}/external/FreeRTOS"
DEMO_DIR="${FREERTOS_ROOT}/${OFFICIAL_DEMO_UPSTREAM}/Demo/${OFFICIAL_DEMO_DIR}"
BUILD_LOG="${ROOT}/build.log"

clone_upstream() {
  rm -rf "${FREERTOS_ROOT}"
  git clone --depth 1 "https://github.com/FreeRTOS/FreeRTOS.git" "${FREERTOS_ROOT}"
  git -C "${FREERTOS_ROOT}" submodule update --init --depth 1 FreeRTOS/Source
  test -f "${FREERTOS_ROOT}/FreeRTOS/Source/tasks.c"
}

install_toolchain() {
  if ! command -v arm-none-eabi-gcc >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y \
      make gcc-arm-none-eabi binutils-arm-none-eabi libnewlib-arm-none-eabi
  fi
}

build_demo() {
  if [[ ! -f "${DEMO_DIR}/Makefile" ]]; then
    echo "Official demo Makefile missing: ${DEMO_DIR}/Makefile"
    ls -la "${FREERTOS_ROOT}/FreeRTOS/Demo" || true
    exit 1
  fi
  echo "Building official demo: ${DEMO_DIR}"
  arm-none-eabi-gcc -dumpversion
  make -C "${DEMO_DIR}" -j"$(nproc)" V=1 2>&1 | tee "${BUILD_LOG}"
  test -n "$(find "${DEMO_DIR}" -maxdepth 2 \( -name '*.elf' -o -name '*.axf' -o -name '*.bin' \) -print -quit)"
}

cd "${ROOT}"
clone_upstream
install_toolchain
build_demo
echo "official_demo_path=${DEMO_DIR}"
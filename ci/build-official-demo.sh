#!/usr/bin/env bash
# Build an upstream FreeRTOS QEMU demo. Used by GitHub Actions and local CI.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=ci/official-demo.env
source "${ROOT}/ci/official-demo.env"
# shellcheck source=ci/demo-profiles.sh
source "${ROOT}/ci/demo-profiles.sh"

# CI matrix / CLI override (default remains ci/official-demo.env).
OFFICIAL_DEMO_DIR="${FREERTOS_DEMO_DIR:-${OFFICIAL_DEMO_DIR}}"

FREERTOS_ROOT="${ROOT}/external/FreeRTOS"
DEMO_DIR="${FREERTOS_ROOT}/${OFFICIAL_DEMO_UPSTREAM}/Demo/${OFFICIAL_DEMO_DIR}"
BUILD_LOG="${ROOT}/build.log"

demo_profile_fields
MAKE_DIR="${DEMO_DIR}/${DEMO_MAKE_SUBDIR}"
GCC="${DEMO_GCC_PREFIX}-gcc"

clone_upstream() {
  rm -rf "${FREERTOS_ROOT}"
  git clone --depth 1 "https://github.com/FreeRTOS/FreeRTOS.git" "${FREERTOS_ROOT}"
  git -C "${FREERTOS_ROOT}" submodule update --init --depth 1 FreeRTOS/Source
  if [[ ${#DEMO_SUBMODULES[@]} -gt 0 ]]; then
    git -C "${FREERTOS_ROOT}" submodule update --init --depth 1 "${DEMO_SUBMODULES[@]}"
  fi
  test -f "${FREERTOS_ROOT}/FreeRTOS/Source/tasks.c"
}

install_toolchain() {
  if command -v "${GCC}" >/dev/null 2>&1; then
    return 0
  fi
  if ! command -v sudo >/dev/null 2>&1 || ! command -v apt-get >/dev/null 2>&1; then
    echo "Toolchain not found: ${GCC} (install manually or use Ubuntu with apt)"
    exit 1
  fi
  sudo apt-get update
  case "${DEMO_GCC_PREFIX}" in
    arm-none-eabi)
      sudo apt-get install -y \
        make gcc-arm-none-eabi binutils-arm-none-eabi libnewlib-arm-none-eabi
      ;;
    riscv64-unknown-elf)
      sudo apt-get install -y \
        make gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf \
        picolibc-riscv64-unknown-elf
      ;;
    *)
      echo "No apt mapping for toolchain prefix: ${DEMO_GCC_PREFIX}"
      exit 1
      ;;
  esac
}

build_demo() {
  if [[ ! -f "${MAKE_DIR}/Makefile" ]]; then
    echo "Demo Makefile missing: ${MAKE_DIR}/Makefile"
    ls -la "${DEMO_DIR}" || true
    exit 1
  fi
  echo "Building official demo: ${OFFICIAL_DEMO_DIR} (make -C ${MAKE_DIR})"
  "${GCC}" -dumpversion
  # shellcheck disable=SC2086
  make -C "${MAKE_DIR}" ${DEMO_MAKE_EXTRA} \
    -j"$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 2)" V=1 2>&1 | tee "${BUILD_LOG}"
  test -n "$(find "${DEMO_DIR}" -maxdepth 4 \( -name '*.elf' -o -name '*.axf' -o -name '*.out' -o -name '*.bin' \) -print -quit)"
}

cd "${ROOT}"
clone_upstream
install_toolchain
build_demo
echo "official_demo_path=${DEMO_DIR}"
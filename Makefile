# ===============================
# Local CMake Makefile
# ===============================

WORKDIR := $(PWD)

BUILD_DIR := build
MAKE_TYPE :=
TARGET := toy

# 通用 CMake 构建命令
BUILD_CMD = cmake -B $(BUILD_DIR) $(MAKE_TYPE) && cmake --build $(BUILD_DIR)

# ===============================
# Default
# ===============================
build: debug

# ===============================
# Debug
# ===============================
debug:
	@mkdir -p build/Debug
	@echo "Build for Debug"
	@$(MAKE) build_base \
		MAKE_TYPE="-DCMAKE_BUILD_TYPE=Debug" \
		BUILD_DIR="build/Debug"

# ===============================
# Release
# ===============================
release:
	@mkdir -p build/Release
	@echo "Build for Release"
	@$(MAKE) build_base \
		MAKE_TYPE="-DCMAKE_BUILD_TYPE=Release" \
		BUILD_DIR="build/Release"

# ===============================
# Core build
# ===============================
build_base:
	@echo "[INFO] CMake build in $(BUILD_DIR)"
	@$(BUILD_CMD)

# ===============================
# Run
# ===============================
run: run_debug

run_debug: debug
	@echo
	@echo "RUNNING Debug"
	@echo
	./bin/Debug/$(TARGET)

run_release: release
	@echo
	@echo "RUNNING Release"
	@echo
	./bin/Release/$(TARGET)

# ===============================
# Debug with GDB
# ===============================
debug_proc: debug
	gdb ./bin/Debug/$(TARGET)

# ===============================
# Clean
# ===============================
clean:
	rm -rf build
	rm -rf bin

.PHONY: build debug release build_base run run_debug run_release debug_proc clean

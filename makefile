BUILD_DIR = "build"

run_tests:
	find . -name "*[ch]pp" | entr sh -c "cmake --build $(BUILD_DIR) && ctest --test-dir $(BUILD_DIR) --rerun-failed --output-on-failure"

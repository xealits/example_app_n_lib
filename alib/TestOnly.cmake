# a minimal CTest script
# to just rebuild & test an already configured build
# no config step etc
set(CTEST_SOURCE_DIRECTORY "${CTEST_SCRIPT_DIRECTORY}")
set(CTEST_BINARY_DIRECTORY "${CTEST_SCRIPT_DIRECTORY}/build") # the build directory is hardcoded
set(CTEST_CMAKE_GENERATOR "Unix Makefiles")

ctest_start(ContinuousTest) # ctest_start is a must
ctest_build()
ctest_test()

# Re-use CDash server details we already have
include(${CTEST_SCRIPT_DIRECTORY}/CTestConfig.cmake)

# Basic information every run should set, values here are just examples
site_name(CTEST_SITE)
set(CTEST_BUILD_NAME ${CMAKE_HOST_SYSTEM_NAME})
set(CTEST_SOURCE_DIRECTORY "${CTEST_SCRIPT_DIRECTORY}")
set(CTEST_BINARY_DIRECTORY "${CTEST_SCRIPT_DIRECTORY}/ctest_build")
set(CTEST_CMAKE_GENERATOR Ninja)
set(CTEST_CONFIGURATION_TYPE RelWithDebInfo)

# Dashboard actions to execute, always clearing the build directory first
# ctest_empty_binary_directory(${CTEST_BINARY_DIRECTORY})
ctest_start(Experimental)
ctest_configure(
  OPTIONS "-DCMAKE_BUILD_TYPE=Coverage"
)
ctest_build()
ctest_test()

find_program(GCOV NAMES gcov)
set(CTEST_COVERAGE_COMMAND "${GCOV}")

ctest_coverage()

# this would not upload the coverage in submit
# not sure if it ran gcovr -- I did not see gcovr output in -VV
#include(CTestCoverageCollectGCOV)
#ctest_coverage_collect_gcov(
#  TARBALL gcov.tar
#)

file(READ .mycdash_token _auth_token)
string(STRIP ${_auth_token} _auth_token)
ctest_submit(
  HTTPHEADER "Authorization: Bearer ${_auth_token}"
)

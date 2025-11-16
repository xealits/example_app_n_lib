cmake_minimum_required(VERSION 3.28)

project(an_app LANGUAGES CXX)
include(CTest) # for ctest-cdash

# Generally useful settings:
# this is the top-level app project, so the standard is known:
set(CMAKE_CXX_STANDARD 23)
# ignore everything in the configured build directory
file(WRITE ${CMAKE_BINARY_DIR}/.gitignore "*")
# run cmake --compile-no-warning-as-error to avoid this
set(CMAKE_COMPILE_WARNING_AS_ERROR ON)


if(CMAKE_BUILD_TYPE STREQUAL "Coverage" AND PROJECT_IS_TOP_LEVEL AND CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
  message(STATUS "${PROJECT_NAME} > setting up Coverage build")

  set(CMAKE_CXX_FLAGS_COVERAGE "-g -O0 --coverage")
  if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    string(APPEND CMAKE_CXX_FLAGS_COVERAGE " -fprofile-abs-path")
  endif()

  set(CMAKE_EXE_LINKER_FLAGS_COVERAGE "--coverage")
  set(CMAKE_SHARED_LINKER_FLAGS_COVERAGE "--coverage")
  set(CMAKE_MODULE_LINKER_FLAGS_COVERAGE "--coverage")

  #configure_file(gcovr.cfg.in gcovr.cfg @ONLY)
endif()

# Actual project:
add_executable(app main.cpp)

# use a library
add_subdirectory(alib)
target_link_libraries(app PRIVATE alib)

get_target_property(AVAR app INTERFACE_INCLUDE_DIRECTORIES)
message(STATUS "INTERFACE_INCLUDE_DIRECTORIES = ${AVAR}")
get_target_property(AVAR app INCLUDE_DIRECTORIES)
message(STATUS "INCLUDE_DIRECTORIES = ${AVAR}")

# Benchmark
add_executable(bench benchmark.cpp)
target_link_libraries(bench PRIVATE alib)

if(BUILD_TESTING)
  add_test(NAME ${PROJECT_NAME}_bench COMMAND $<TARGET_FILE:bench>)
  message(STATUS "${PROJECT_NAME} > set up CTest")

  add_test(NAME ${PROJECT_NAME}_app_coverage COMMAND $<TARGET_FILE:app>)
  message(STATUS "${PROJECT_NAME} > added app CTest for coverage")
endif()


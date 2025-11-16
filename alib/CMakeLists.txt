cmake_minimum_required(VERSION 3.28)

project(alib LANGUAGES CXX)
include(CTest)

# only set the cxx_standard if it is not set by someone else
if (NOT DEFINED CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 23)
endif()

# the sources of the lib:
# the source code and the interface header
add_library(alib lib.cpp)
target_sources(alib INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}/include/lib.hpp)
target_include_directories(alib INTERFACE ${PROJECT_SOURCE_DIR}/include)
#target_include_directories(alib
#  INTERFACE
#  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/include>
#)

get_target_property(AVAR alib INTERFACE_INCLUDE_DIRECTORIES)
message(STATUS "${PROJECT_NAME} > INTERFACE_INCLUDE_DIRECTORIES = ${AVAR}")
get_target_property(AVAR alib INCLUDE_DIRECTORIES)
message(STATUS "${PROJECT_NAME} > INCLUDE_DIRECTORIES = ${AVAR}")

if(BUILD_TESTING)
  add_subdirectory(tests)

  # CTest setup
  # not sure if it belongs in CMakeLists.txt
  # let's move it to CTestConfig.cmake? -- it does not work there
  # ENABLE_TESTING() # not sure what this does - kitware says it's required
  # https://www.kitware.com/ctest-and-cdash-testing-without-a-build-system/
  #include(CTest)

  #add_test(NAME test_all COMMAND tests )
  add_test(NAME ${PROJECT_NAME}_test_all COMMAND $<TARGET_FILE:${PROJECT_NAME}_tests>)
  message(STATUS "${PROJECT_NAME} > set up CTest")
endif()

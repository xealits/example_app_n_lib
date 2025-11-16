cmake_minimum_required(VERSION 3.28)

# only set the cxx_standard if it is not set by someone else
if(NOT DEFINED CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 23)
endif()

# get Catch2
if(TARGET Catch2::Catch2)
  message(STATUS "${PROJECT_NAME} > GOT Catch2 from parent project")

else()
  #find_package(Catch2 3 QUIET) # OPTIONAL in cmake 4
  #message(STATUS "${PROJECT_NAME} > tried find_package(Catch2 3) ${Catch2_FOUND}")

  #if(TARGET Catch2::Catch2)
  #  message(STATUS "${PROJECT_NAME} > Top level - got Catch2 by find_package")

  #else()
  #  message(STATUS "${PROJECT_NAME} > Top level - FetchContent Catch2")

  #  include(FetchContent)
  #  FetchContent_Declare(
  #    Catch2
  #    GIT_REPOSITORY https://github.com/catchorg/Catch2.git
  #    GIT_TAG        v3.8.1 # or a later release
  #  )
  #  FetchContent_MakeAvailable(Catch2)
  #endif()

  message(STATUS "${PROJECT_NAME} > Top level - FetchContent Catch2 w FIND_PACKAGE_ARGS 3")

  include(FetchContent)
  FetchContent_Declare(
    Catch2
    GIT_REPOSITORY https://github.com/catchorg/Catch2.git
    GIT_TAG        v3.8.1 # or a later release
    FIND_PACKAGE_ARGS 3
  )
  FetchContent_MakeAvailable(Catch2)
endif()

# check that Catch2 target exists
#get_target_property(dirs Catch2 INCLUDE_DIRECTORIES)
#message(STATUS "${PROJECT_NAME} > Catch2 ${dirs}")
if(TARGET Catch2::Catch2)
  message(STATUS "${PROJECT_NAME} > GOT Catch2")
endif()

add_executable(${PROJECT_NAME}_tests test.cpp)
target_link_libraries(${PROJECT_NAME}_tests PRIVATE Catch2::Catch2WithMain)
target_link_libraries(${PROJECT_NAME}_tests PRIVATE alib)
message(STATUS "${PROJECT_NAME} > tests in ${PROJECT_NAME}_tests")

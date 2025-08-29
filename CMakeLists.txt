cmake_minimum_required(VERSION 3.19)
project(cmake_test_project LANGUAGES CXX)
option(ENABLE_TESTS "Build with testing" ON)

add_executable(${CMAKE_PROJECT_NAME} main.cpp)

add_library(${CMAKE_PROJECT_NAME}_math OBJECT
    lib/math.hpp 
    lib/math.cpp
)

target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE $<TARGET_OBJECTS:${CMAKE_PROJECT_NAME}_math>)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

include(gtest)

set_up_tests()
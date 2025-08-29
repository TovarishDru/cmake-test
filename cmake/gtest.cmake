
function(set_up_tests)

    if (ENABLE_TESTS)
        message(STATUS "Test enabled for build")
        find_package(GTest REQUIRED)
        enable_testing()

        add_executable(${CMAKE_PROJECT_NAME}_test
            tests/math_test.cpp
        )

        target_link_libraries(${CMAKE_PROJECT_NAME}_test
            PRIVATE
            $<TARGET_OBJECTS:${CMAKE_PROJECT_NAME}_math>
            GTest::gtest
            GTest::gtest_main
        )

        include(GoogleTest)
        gtest_discover_tests(${CMAKE_PROJECT_NAME}_test)
    else()
        message(STATUS "Test disabled for build")
    endif()

endfunction()
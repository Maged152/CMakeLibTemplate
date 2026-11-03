# googletest is declared in cmake/FetchDependencies.cmake; it is only
# fetched/built when this file is processed, so a lib-only build
# never downloads it.
FetchContent_MakeAvailable(googletest)
include(GoogleTest)

# Find all test source files
file(GLOB_RECURSE TEST_SOURCES *.cpp)

# Create a target for each test file
foreach(TEST_SOURCE ${TEST_SOURCES})
    get_filename_component(TEST_NAME ${TEST_SOURCE} NAME_WE)

    add_executable(${TEST_NAME} ${TEST_SOURCE})
    target_link_libraries(${TEST_NAME} ${PARENT_PROJECT_NAME} GTest::gtest_main)

    gtest_discover_tests(${TEST_NAME})

    add_custom_target(Test_${TEST_NAME}
        COMMAND $<TARGET_FILE:${TEST_NAME}>
        DEPENDS ${TEST_NAME}
        COMMENT "Running ${TEST_NAME} test"
    )
endforeach()
# Find all examples source files
file(GLOB_RECURSE EXAMPLE_SOURCES *.cpp)

foreach(EXAMPLE_SOURCE ${EXAMPLE_SOURCES})
    get_filename_component(EXAMPLE_NAME ${EXAMPLE_SOURCE} NAME_WE)
    add_executable(${EXAMPLE_NAME} ${EXAMPLE_SOURCE})
    target_link_libraries(${EXAMPLE_NAME} PRIVATE ${PARENT_PROJECT_NAME})

    add_custom_target(Example_${EXAMPLE_NAME}
        COMMAND $<TARGET_FILE:${EXAMPLE_NAME}>
        DEPENDS ${EXAMPLE_NAME}
        COMMENT "Running ${EXAMPLE_NAME} example"
    )
endforeach()
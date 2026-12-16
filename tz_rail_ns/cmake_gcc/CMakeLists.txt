# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	tz_rail_ns
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Exclude these application sources from the SLC object library.
set_source_files_properties(
    "../app_psa_crypto_ecdh.c"
    "../app_psa_crypto_key.c"
    PROPERTIES HEADER_FILE_ONLY TRUE
)

# Include the definition of the slc_tz_rail_ns target,
# which contains the content of the SLC project
include(tz_rail_ns.cmake)

# Disable floating-point format support in the SDK printf implementation.
target_compile_definitions(slc PUBLIC
    PRINTF_DISABLE_SUPPORT_FLOAT
)

add_executable(tz_rail_ns
    # Add additional sources here
)

target_include_directories(tz_rail_ns PUBLIC
    # Add additional include paths here
)

target_compile_definitions(tz_rail_ns PUBLIC
    # Add additional macros here
)

target_compile_options(tz_rail_ns PUBLIC
    # Set additional compiler flags here
)

target_link_options(tz_rail_ns PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(tz_rail_ns PRIVATE
    slc
)

# Include managed project content if available
include(tz_rail_ns_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(tz_rail_ns PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET tz_rail_ns
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:tz_rail_ns>" "$<TARGET_FILE_DIR:tz_rail_ns>/$<TARGET_FILE_BASE_NAME:tz_rail_ns>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:tz_rail_ns>" "$<TARGET_FILE_DIR:tz_rail_ns>/$<TARGET_FILE_BASE_NAME:tz_rail_ns>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:tz_rail_ns>" "$<TARGET_FILE_DIR:tz_rail_ns>/$<TARGET_FILE_BASE_NAME:tz_rail_ns>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET tz_rail_ns
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
endif()

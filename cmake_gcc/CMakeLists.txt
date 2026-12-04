# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(tz_rail_ws)

include(ExternalProject)

ExternalProject_Add(tz_rail_s
  SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/../tz_rail_s/cmake_gcc
  BINARY_DIR ${CMAKE_CURRENT_LIST_DIR}/../tz_rail_s/cmake_gcc/build
  CMAKE_ARGS --preset project
  BUILD_COMMAND ${CMAKE_COMMAND} --build . --config $<CONFIG>
  INSTALL_COMMAND ""
  BUILD_ALWAYS true
  USES_TERMINAL_BUILD 1
  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../tz_rail_s/cmake_gcc
)
ExternalProject_Add(tz_rail_ns
  SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/../tz_rail_ns/cmake_gcc
  BINARY_DIR ${CMAKE_CURRENT_LIST_DIR}/../tz_rail_ns/cmake_gcc/build
  CMAKE_ARGS --preset project
  BUILD_COMMAND ${CMAKE_COMMAND} --build . --config $<CONFIG>
  INSTALL_COMMAND ""
  BUILD_ALWAYS true
  USES_TERMINAL_BUILD 1
  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../tz_rail_ns/cmake_gcc
)

ExternalProject_Add_StepDependencies(tz_rail_ns build tz_rail_s)


set(post_build_command ${POST_BUILD_EXE} postbuild "./tz_rail_ws.slpb")


add_custom_target(postbuild ALL
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)

add_dependencies(postbuild tz_rail_s tz_rail_ns)

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJytUl9P2zAQ/ypWhCZ4WK5s0h66MDRRHiIldJpbCaRIkesc4OHYmc8hjGnffUdL2yA27WWPd/79u/P9TGRefinys3xxVcvFcpbPazkvlot8flGX89l5kUyT7PShteIeAxnvTqrkOJ1UiUCnfWPcDTc+y7M8r5LTT5XLSultHxlIglmOpg9kGHIbYzcFGIYhHd6nPtzAu8nkGC7LQupbbNVb4ygqp5GVmTF1/kK1SJ3SuAEUXqu48R9pkbFqRan2LRDB1jpF7QMrcR4hMnruriuut6jSN73Fr3iNgWdBEqZhcbI6HXy4W1unjYqqSmBHnZUzvDbOPPH/jn+GM6HzFFe9sY2M2O3a/LBvHhxy+la5BsOR2OHFm++9jx8PDrfpjyA+1kEZWw+Uku1WG0AGr+Uz+LNt1gX/DXUUjlfL0beCxDu3+/XCkvirgVBjaJQDadrOGm3iDxn7xni4/1DvJh6lgpEe/NPU/W9XN7LN4MVPbe4ARoeQwf5OuUx+/QbELQ9B=END_SIMPLICITY_STUDIO_METADATA
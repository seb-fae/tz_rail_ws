# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/../tz_rail_ns/cmake_gcc")
  file(MAKE_DIRECTORY "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/../tz_rail_ns/cmake_gcc")
endif()
file(MAKE_DIRECTORY
  "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/../tz_rail_ns/cmake_gcc/build"
  "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix"
  "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix/tmp"
  "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix/src/tz_rail_ns-stamp"
  "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix/src"
  "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix/src/tz_rail_ns-stamp"
)

set(configSubDirs base)
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix/src/tz_rail_ns-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/Users/secerdan/SimplicityStudio/v6_workspace/tz_rail_ws/cmake_gcc/build/tz_rail_ns-prefix/src/tz_rail_ns-stamp${cfgdir}") # cfgdir has leading slash
endif()

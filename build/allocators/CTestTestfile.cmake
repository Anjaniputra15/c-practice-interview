# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/allocators
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/allocators
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(allocs_test "/Users/baba/Downloads/cpp-masters-master/build/allocators/allocs_unit")
set_tests_properties(allocs_test PROPERTIES  DEPENDS "allocs_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/allocators/CMakeLists.txt;31;add_gtest;/Users/baba/Downloads/cpp-masters-master/allocators/CMakeLists.txt;0;")

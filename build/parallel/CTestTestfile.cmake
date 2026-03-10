# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/parallel
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/parallel
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(parallel_test "/Users/baba/Downloads/cpp-masters-master/build/parallel/parallel_unit")
set_tests_properties(parallel_test PROPERTIES  DEPENDS "parallel_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/parallel/CMakeLists.txt;24;add_gtest;/Users/baba/Downloads/cpp-masters-master/parallel/CMakeLists.txt;0;")

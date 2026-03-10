# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/runtimepoly
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/runtimepoly
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(runtimepoly_test "/Users/baba/Downloads/cpp-masters-master/build/runtimepoly/runtimepoly_unit")
set_tests_properties(runtimepoly_test PROPERTIES  DEPENDS "runtimepoly_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/runtimepoly/CMakeLists.txt;37;add_gtest;/Users/baba/Downloads/cpp-masters-master/runtimepoly/CMakeLists.txt;0;")

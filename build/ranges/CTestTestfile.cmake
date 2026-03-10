# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/ranges
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/ranges
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(ranges_test "/Users/baba/Downloads/cpp-masters-master/build/ranges/ranges_unit")
set_tests_properties(ranges_test PROPERTIES  DEPENDS "ranges_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/ranges/CMakeLists.txt;51;add_gtest;/Users/baba/Downloads/cpp-masters-master/ranges/CMakeLists.txt;0;")

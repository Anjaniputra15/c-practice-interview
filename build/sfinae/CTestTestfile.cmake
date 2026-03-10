# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/sfinae
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/sfinae
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(sfinae_test "/Users/baba/Downloads/cpp-masters-master/build/sfinae/sfinae_unit")
set_tests_properties(sfinae_test PROPERTIES  DEPENDS "sfinae_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/sfinae/CMakeLists.txt;37;add_gtest;/Users/baba/Downloads/cpp-masters-master/sfinae/CMakeLists.txt;0;")

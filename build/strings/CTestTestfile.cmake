# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/strings
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/strings
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(strings_test "/Users/baba/Downloads/cpp-masters-master/build/strings/strings_unit")
set_tests_properties(strings_test PROPERTIES  DEPENDS "strings_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/strings/CMakeLists.txt;24;add_gtest;/Users/baba/Downloads/cpp-masters-master/strings/CMakeLists.txt;0;")

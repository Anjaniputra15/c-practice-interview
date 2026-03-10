# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/functempls
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/functempls
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(functempls_test "/Users/baba/Downloads/cpp-masters-master/build/functempls/functempls_unit")
set_tests_properties(functempls_test PROPERTIES  DEPENDS "functempls_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/functempls/CMakeLists.txt;40;add_gtest;/Users/baba/Downloads/cpp-masters-master/functempls/CMakeLists.txt;0;")

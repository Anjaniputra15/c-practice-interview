# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/smartptrs
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/smartptrs
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(smartptrs_test "/Users/baba/Downloads/cpp-masters-master/build/smartptrs/smartptrs_unit")
set_tests_properties(smartptrs_test PROPERTIES  DEPENDS "smartptrs_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/smartptrs/CMakeLists.txt;26;add_gtest;/Users/baba/Downloads/cpp-masters-master/smartptrs/CMakeLists.txt;0;")

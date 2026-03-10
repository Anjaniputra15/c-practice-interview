# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/concurrency
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/concurrency
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(concurrency_test "/Users/baba/Downloads/cpp-masters-master/build/concurrency/concurrency_unit")
set_tests_properties(concurrency_test PROPERTIES  DEPENDS "concurrency_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/concurrency/CMakeLists.txt;41;add_gtest;/Users/baba/Downloads/cpp-masters-master/concurrency/CMakeLists.txt;0;")

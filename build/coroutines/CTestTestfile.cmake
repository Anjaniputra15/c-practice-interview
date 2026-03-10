# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/coroutines
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/coroutines
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(coroutines_test "/Users/baba/Downloads/cpp-masters-master/build/coroutines/coroutines_unit")
set_tests_properties(coroutines_test PROPERTIES  DEPENDS "coroutines_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/coroutines/CMakeLists.txt;32;add_gtest;/Users/baba/Downloads/cpp-masters-master/coroutines/CMakeLists.txt;0;")

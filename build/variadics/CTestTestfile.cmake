# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/variadics
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/variadics
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(variadic_test "/Users/baba/Downloads/cpp-masters-master/build/variadics/variadic_unit")
set_tests_properties(variadic_test PROPERTIES  DEPENDS "variadic_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/variadics/CMakeLists.txt;50;add_gtest;/Users/baba/Downloads/cpp-masters-master/variadics/CMakeLists.txt;0;")

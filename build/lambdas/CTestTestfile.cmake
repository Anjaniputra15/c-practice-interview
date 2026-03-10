# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/lambdas
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/lambdas
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(lambdas_test "/Users/baba/Downloads/cpp-masters-master/build/lambdas/lambdas_unit")
set_tests_properties(lambdas_test PROPERTIES  DEPENDS "lambdas_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/lambdas/CMakeLists.txt;41;add_gtest;/Users/baba/Downloads/cpp-masters-master/lambdas/CMakeLists.txt;0;")

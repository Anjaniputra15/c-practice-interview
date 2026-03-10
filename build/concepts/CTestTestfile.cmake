# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/concepts
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/concepts
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(concepts_test "/Users/baba/Downloads/cpp-masters-master/build/concepts/concepts_unit")
set_tests_properties(concepts_test PROPERTIES  DEPENDS "concepts_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/concepts/CMakeLists.txt;35;add_gtest;/Users/baba/Downloads/cpp-masters-master/concepts/CMakeLists.txt;0;")

# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/atomics
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/atomics
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(atomics_test "/Users/baba/Downloads/cpp-masters-master/build/atomics/atomics_unit")
set_tests_properties(atomics_test PROPERTIES  DEPENDS "atomics_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/atomics/CMakeLists.txt;36;add_gtest;/Users/baba/Downloads/cpp-masters-master/atomics/CMakeLists.txt;0;")

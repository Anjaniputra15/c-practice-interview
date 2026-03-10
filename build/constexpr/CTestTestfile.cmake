# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/constexpr
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/constexpr
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(cexpr_test "/Users/baba/Downloads/cpp-masters-master/build/constexpr/cexpr_unit")
set_tests_properties(cexpr_test PROPERTIES  DEPENDS "cexpr_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/constexpr/CMakeLists.txt;44;add_gtest;/Users/baba/Downloads/cpp-masters-master/constexpr/CMakeLists.txt;0;")

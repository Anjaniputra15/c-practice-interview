# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/inference
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/inference
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(inference_test "/Users/baba/Downloads/cpp-masters-master/build/inference/inference_unit")
set_tests_properties(inference_test PROPERTIES  DEPENDS "inference_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/inference/CMakeLists.txt;32;add_gtest;/Users/baba/Downloads/cpp-masters-master/inference/CMakeLists.txt;0;")

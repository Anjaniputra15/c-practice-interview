# CMake generated Testfile for 
# Source directory: /Users/baba/Downloads/cpp-masters-master/queues
# Build directory: /Users/baba/Downloads/cpp-masters-master/build/queues
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(queues_test "/Users/baba/Downloads/cpp-masters-master/build/queues/queues_unit")
set_tests_properties(queues_test PROPERTIES  DEPENDS "queues_unit" WORKING_DIRECTORY "/Users/baba/Downloads/cpp-masters-master/build" _BACKTRACE_TRIPLES "/Users/baba/Downloads/cpp-masters-master/CMakeLists.txt;40;add_test;/Users/baba/Downloads/cpp-masters-master/queues/CMakeLists.txt;35;add_gtest;/Users/baba/Downloads/cpp-masters-master/queues/CMakeLists.txt;0;")

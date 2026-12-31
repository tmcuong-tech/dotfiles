# CMake generated Testfile for 
# Source directory: /home/tmcuong/Downloads/Tide-island
# Build directory: /home/tmcuong/Downloads/Tide-island/build-release-installer
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(tlp_password "/home/tmcuong/Downloads/Tide-island/build-release-installer/tlp_password_tests")
set_tests_properties(tlp_password PROPERTIES  TIMEOUT "20" _CMAKE_TEST_BUILD_DEPENDS "/home/tmcuong/Downloads/Tide-island/build-release-installer/tlp_password_tests" _BACKTRACE_TRIPLES "/home/tmcuong/Downloads/Tide-island/CMakeLists.txt;324;add_test;/home/tmcuong/Downloads/Tide-island/CMakeLists.txt;0;")
subdirs("Tide-island-app")

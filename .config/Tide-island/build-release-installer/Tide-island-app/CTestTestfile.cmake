# CMake generated Testfile for 
# Source directory: /home/tmcuong/dotfiles/.config/Tide-island/Tide-island-app
# Build directory: /home/tmcuong/dotfiles/.config/Tide-island/build-release-installer/Tide-island-app
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(tide_island_shortcut_config "/home/tmcuong/dotfiles/.config/Tide-island/build-release-installer/Tide-island-app/tide_island_shortcut_config_tests")
set_tests_properties(tide_island_shortcut_config PROPERTIES  _CMAKE_TEST_BUILD_DEPENDS "/home/tmcuong/dotfiles/.config/Tide-island/build-release-installer/Tide-island-app/tide_island_shortcut_config_tests" _BACKTRACE_TRIPLES "/home/tmcuong/dotfiles/.config/Tide-island/Tide-island-app/CMakeLists.txt;53;add_test;/home/tmcuong/dotfiles/.config/Tide-island/Tide-island-app/CMakeLists.txt;0;")
add_test(tide_island_config_qml "/home/tmcuong/dotfiles/.config/Tide-island/build-release-installer/Tide-island-app/tide-island-config-app" "--validate-qml")
set_tests_properties(tide_island_config_qml PROPERTIES  ENVIRONMENT "QT_QPA_PLATFORM=offscreen" _CMAKE_TEST_BUILD_DEPENDS "/home/tmcuong/dotfiles/.config/Tide-island/build-release-installer/Tide-island-app/tide-island-config-app" _BACKTRACE_TRIPLES "/home/tmcuong/dotfiles/.config/Tide-island/Tide-island-app/CMakeLists.txt;124;add_test;/home/tmcuong/dotfiles/.config/Tide-island/Tide-island-app/CMakeLists.txt;0;")

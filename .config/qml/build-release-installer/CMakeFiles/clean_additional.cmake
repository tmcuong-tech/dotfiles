# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Release")
  file(REMOVE_RECURSE
  "CMakeFiles/IslandBackend_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/IslandBackend_autogen.dir/ParseCache.txt"
  "CMakeFiles/IslandBackendplugin_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/IslandBackendplugin_autogen.dir/ParseCache.txt"
  "CMakeFiles/lyricsmpris_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/lyricsmpris_autogen.dir/ParseCache.txt"
  "CMakeFiles/tlp_password_tests_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/tlp_password_tests_autogen.dir/ParseCache.txt"
  "IslandBackend_autogen"
  "IslandBackendplugin_autogen"
  "Tide-island-app/CMakeFiles/tide-island-config-app_autogen.dir/AutogenUsed.txt"
  "Tide-island-app/CMakeFiles/tide-island-config-app_autogen.dir/ParseCache.txt"
  "Tide-island-app/CMakeFiles/tide_island_shortcut_config_tests_autogen.dir/AutogenUsed.txt"
  "Tide-island-app/CMakeFiles/tide_island_shortcut_config_tests_autogen.dir/ParseCache.txt"
  "Tide-island-app/tide-island-config-app_autogen"
  "Tide-island-app/tide_island_shortcut_config_tests_autogen"
  "lyricsmpris_autogen"
  "tlp_password_tests_autogen"
  )
endif()

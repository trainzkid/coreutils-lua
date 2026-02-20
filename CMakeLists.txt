cmake_minimum_required(VERSION 3.31)
project(coreutils-lua NONE)

#find_package(Lua REQUIRED)
#if(Lua_FOUND AND NOT TARGET Lua::Lua)
#	add_library(Lua::Lua INTERFACE IMPORTED)
#	set_target_properties(Lua::Lua PROPERTIES
#		INTERFACE_INCLUDE_DIRECTORIES "${LUA_INCLUDE_DIR}"
#		INTERFACE_LINK_LIBRARIES "${LUA_LIBRARIES}"
#	)
#endif()

include_directories(head)
add_subdirectory(src)

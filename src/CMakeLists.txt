add_custom_target(cat ALL
	COMMAND ${CMAKE_COMMAND} -E copy_if_different
	${CMAKE_SOURCE_DIR}/src/cat.lua
	${CMAKE_BINARY_DIR}/cat.lua
	COMMENT "Copying Lua script to build directory"
)

#target_link_libraries(cat PRIVATE Lua::Lua)

include(FetchContent)
FetchContent_Declare(
	alt-getopt
	GIT_REPOSITORY https://github.com/cheusov/lua-alt-getopt
	GIT_TAG master
)
FetchContent_MakeAvailable(alt-getopt)   

file(COPY ${alt-getopt_SOURCE_DIR}/alt_getopt.lua
	DESTINATION ${CMAKE_BINARY_DIR})

#add_custom_command(TARGET cat.lua POST_BUILD
#	COMMAND ${CMAKE_COMMAND} -E copy_if_different
#	${CMAKE_CURRENT_SOURCE_DIR}/src/cat.lua
#	$<TARGET_FILE_DIR:cat.lua>
#)

#install(FILES ${alt-getopt_SOURCE_DIR}/alt-getopt.lua DESTINATION share/coreutils/lua)
#install(FILES src/cat.lua DESTINATION bin)

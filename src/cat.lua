#!/usr/bin/env lua
local program = {
	_NAME = "cat",
	_VERSION = "1.0",
	_DESCRIPTION = "Concatenate FILE(s) to standard output.",
	_URL = "",
	_LICENSE = [[
		MIT
	]]
}

local alt_getopt = require("alt_getopt")

local args = {...}

local infile

io.input(io.stdin)
io.output(io.stdout)

function program.usage()
	print(string.format("Usage: %s [OPTION]... [FILE]...",program._NAME))
	print("Concatenate FILE(s) to standard output.")
	print("")
	print("With no FILE, or when FILE is -, read standard input.")
	print("")
	print("  -A, --show-all           equivalent to -vET")
	print("  -b, --number-nonblank    number nonempty output lines, overrides -n")
	print("  -e                       equivalent to -vE")
	print("  -E, --show-ends          display $ or ^M$ at end of each line")
	print("  -n, --number             number all output lines")
	print("  -s, --squeeze-blank      suppress repeated empty output lines")
	print("  -t                       equivalent to -vT")
	print("  -T, --show-tabs          display TAB characters as ^I")
	print("  -u                       (ignored)")
	print("  -v, --show-nonprinting   use ^ and M- notation, except for LFD and TAB")
	-- Todo: Move these two to a common lib/include with var names HELP_OPTION_DESCRIPTION and VERSION_OPTION_DESCRIPTION respectively
	print("      --help        display this help and exit")
	print("      --version     output version information and exit")
	print("")
	print("Examples:")
	print(string.format("  %s f - g  Output f's contents, then standard input, then g's contents.",program._NAME))
	print(string.format("  %s        Copy standard input to standard output.",program._NAME))
end

program.usage()

return 0

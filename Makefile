# Makefile
#
# Description: GNU Makefile that compiles and links the HelloWorld Assembler program
#
# Note:        You need to use [tab], space is not allowed
#

HelloWorld: HelloWorld.o
	ld -o HelloWorld HelloWorld.o \
		-macos_version_min 14.0.0 \
		-lSystem \
		-syslibroot `xcrun -sdk macosx --show-sdk-path` \
		-e _main \
		-arch arm64

HelloWorld.o: HelloWorld.s
	as -o HelloWorld.o HelloWorld.s

clean:
	rm -f HelloWorld HelloWorld.o

.PHONY: clean

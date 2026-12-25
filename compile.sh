#!/bin/bash

function usage {
	echo "Usage: $0 {debug|release|debug-logs}"
	echo "       $0 {-h|--help}"
}

if [[ $# -eq 1 && ( "$1" == "-h" || "$1" == "--help" ) ]]; then
	usage
	exit 0
fi

if [[ $# -ne 1 ]]; then
	usage >&2
	exit 2
fi

case "$1" in
	debug)
		CMAKE_BUILD_TYPE=Debug
		BUILD_DIR=build-debug
		;;
	release)
		CMAKE_BUILD_TYPE=Release
		BUILD_DIR=build-release
		;;
	debug-logs)
		CMAKE_BUILD_TYPE=DebugWithLogs
		BUILD_DIR=build-debug-logs
		;;
	*)
		echo "Unknown build mode: $1" >&2
		usage >&2
		exit 2
		;;
esac

function compile_project {
	mkdir -p "$BUILD_DIR"
	
	cd "$BUILD_DIR"
	cmake .. -DCMAKE_BUILD_TYPE="$CMAKE_BUILD_TYPE" "$@"
	make -j4
	cd ..
}

ALE_DIR=$PWD/ale
INTERPRETER_DIR=$PWD/interpreter

for d in ale; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d

	compile_project

	cd ..
done

for d in ale-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d

	compile_project -DALE_DIR=$ALE_DIR

	cd ..
done

for d in ale-profiling; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d

	compile_project -DALE_DIR=$ALE_DIR

	cd ..
done

for d in interpreter; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d

	compile_project -DALE_DIR=$ALE_DIR

	cd ..
done


for d in interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d

	compile_project -DALE_DIR=$ALE_DIR -DINTERPRETER_DIR=$INTERPRETER_DIR

	cd ..
done


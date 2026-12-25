#!/bin/bash

function compile_project {
	mkdir -p build-debug-logs build-debug
	
	cd build-debug-logs
	cmake .. -DCMAKE_BUILD_TYPE=DebugWithLogs $1 $2
	make -j4
	cd ..

	cd build-debug
	cmake .. -DCMAKE_BUILD_TYPE=Debug $1 $2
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


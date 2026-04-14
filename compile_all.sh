#!/bin/bash

for d in ale ale-tests interpreter interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d
	cd build-debug-logs ; make -j4 ; cd ..
	cd build-debug ; make -j4 ; cd ..
	cd ..
done

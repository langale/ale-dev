#!/bin/bash

for d in ale interpreter; do
	echo "$d"
	cd $d
	cd build-debug-logs ; make -j4 ; cd ..
	cd build-debug ; make -j4 ; cd ..
	cd ..

	echo "$d-tests"
	cd $d-tests
	cd build-debug-logs ; make -j4 ; cd ..
	cd build-debug ; make -j4 ; cd ..
	cd ..
done

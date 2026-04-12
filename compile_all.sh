#!/bin/bash

for d in ale interpreter; do
	echo "$d"
	cd build-debug-logs ; make -j4 ; cd ..
	cd build-debug ; make -j4 ; cd ..

	echo "$d-tests"
	cd build-debug-logs ; make -j4 ; cd ..
	cd build-debug ; make -j4 ; cd ..
done

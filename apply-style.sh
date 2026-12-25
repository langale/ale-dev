#!/bin/bash

for d in ale ale-profiling ale-tests interpreter interpreter-tests; do

	echo "====================="
	echo $d
	
	cd $d
	./apply-style.sh
	cd ..
done

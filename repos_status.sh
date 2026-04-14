#!/bin/bash

for d in ale ale-tests interpreter interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d
	git status
	cd ..
done

#!/bin/bash

for d in ale ale-profiling ale-tests interpreter interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cd $d
	du -hs .git
	git gc --aggressive
	du -hs .git
	cd ..
done

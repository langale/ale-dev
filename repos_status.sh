#!/bin/bash

for d in ale ale-tests interpreter interpreter-tests; do
	echo "$d"
	cd $d
	git status
	cd ..
done

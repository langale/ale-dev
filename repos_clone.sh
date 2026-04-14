#!/bin/bash

for d in ale ale-tests interpreter interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	git clone git@github.com:langale/$d
done

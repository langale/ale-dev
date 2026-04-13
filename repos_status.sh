#!/bin/bash

for d in ale interpreter; do
	echo "$d"
	cd $d
	git status
	cd ..

	echo "$d-tests"
	cd $d-tests
	git status
	cd ..
done

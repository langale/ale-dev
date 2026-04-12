#!/bin/bash

for d in ale interpreter; do
	echo "$d"
	git clone git@github.com:langale/$d

	echo "$d-tests"
	git clone git@github.com:langale/$d-tests
done

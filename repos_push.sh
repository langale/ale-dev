#!/bin/bash

for d in ale interpreter; do
	echo "$d"
	cd $d && git push && cd ..

	echo "$d-tests"
	cd $d-tests && git push && cd ..
done

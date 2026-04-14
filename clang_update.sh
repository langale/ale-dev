#!/bin/bash

for d in ale ale-tests interpreter interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cp .clang-format $d/.clang-format
	cp .clang-tidy $d/.clang-tidy
done


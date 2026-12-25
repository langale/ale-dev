#!/bin/bash

for d in ale ale-profiling ale-tests interpreter interpreter-tests; do
	echo "======================="
	echo "$d"
	echo "-----------------------"
	cp coding-style/.clang-format $d/.clang-format
	cp coding-style/.clang-tidy $d/.clang-tidy
done


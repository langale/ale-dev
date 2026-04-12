#!/bin/bash

for d in ale interpreter; do
	echo "$d"
	cp .clang-format $d/.clang-format
	cp .clang-tidy $d/.clang-tidy

	echo "$d-tests"
	cp .clang-format $d/.clang-format
	cp .clang-tidy $d/.clang-tidy
done


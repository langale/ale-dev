#!/bin/bash

new_branch_name=$1

if [ -z $new_branch_name ]; then
	echo "Error: new branch name needed"
	exit
fi

for d in ale ale-tests ale-profiling interpreter interpreter-tests; do
	cd $d
	git pull
	git switch -c $new_branch_name
	git push -u origin $new_branch_name
	cd ..
done

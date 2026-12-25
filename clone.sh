#!/bin/bash
set -euo pipefail

declare -A deps=(
	[ale]=""
	[ale-profiling]="ale"
	[ale-tests]="ale"
	[compiler]="ale"
	[compiler-tests]="compiler"
	[interpreter]="ale"
	[interpreter-tests]="interpreter"
)

function show_help() {
	declare -A seen=()
	local -a order=()

	for key in "${!deps[@]}"; do
		value="${deps[$key]}"
		echo "    $key"
	done
}

function update_repo() {
	local repo="$1"
	
	if [[ ! -d $repo ]]; then
		
		mkdir $repo
		cd $repo
		git clone git@github.com:langale/$repo
		cd ..
		
	else
		
		echo "    Repository '$repo' already exists"
		if [[ $update -eq 1 ]]; then
			echo "    Pulling..."
			cd $repo
			git pull
			cd ..
		fi
		
	fi
}

function walk() {
	local node="$1"
	echo "Clone repository: $node"
	update_repo "$node"
	
	local child
	for child in ${deps[$node]}; do
		walk "$child"
	done
}


repository=""
update=0

for i in "$@"; do
	case $i in
		-h|--help)
		show_help
		exit 0
		;;
			
		--dir=*|-d=*)
		repository="${i#*=}"
		shift
		;;
		
		--update|-u)
		update=1
		shift
		;;
		
		*)
		echo -e "\e[1;4;31mError:\e[0m Option $i unknown"
		exit 1
		;;
	esac
done

walk $repository

#!/bin/sh
set -eu

date="$(date '+%D %T')"

fetch(){
	line=${1?}
	local hash package
	read hash package <<< "${line}"
	local ref=$(printf "stagex/%s@sha256:%s" "$package" "$hash")

	docker pull --platform linux/amd64 ${ref}
	rm -rf "out/${package}"
	mkdir -p "out/${package}"
	docker save ${ref} | tar -xC out/${package}
}

if [ ! -d "digests" ]; then
    echo "Error: digests directory not found"
    exit 1
fi

for digest_file in digests/*.txt; do
    while read line; do
        echo "Processing ${line}"
        fetch "${line}"
    done < "$digest_file"
done

find out -type f -exec touch -d "$date" {} +

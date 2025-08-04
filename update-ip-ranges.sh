#!/bin/sh -eu

ip_ranges=$(dig +short qc8m7z2q.pipedrive.blue)

echo "$ip_ranges" | sort > ip-ranges.txt

echo "$ip_ranges" | sort | jq -R -s 'split("\n")[:-1]' > ip-ranges.json

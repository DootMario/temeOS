#!/bin/bash


files=$(find /data ! -name "all_ips.txt" -type f -name "*.txt")

# ipv4 4 octeti : nr 0-255
# ipv6 dumnezeu cu mila
octet="25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9][0-9]|[0-9]"
for f in $files; do
    [ -r "$f" ] && { ips=grep -oE "($octet)\\.($octet)\\.($octet)\\.($octet)" "$f") && [ -n "$ips" ] && echo "$ips" >> "/data/all_ips.txt";}
done

# sortam si luam tot ce e unic apoi le rescriem in fisier
cat "/data/all_ips.txt" | sort | uniq > "/data/tmp_ips.txt" && mv "/data/tmp_ips.txt" "/data/all_ips.txt"
rm "/data/tmp_ips.txt"

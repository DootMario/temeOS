#!/bin/bash


mkdir -p /etc/processed

# verifica daca cumva esti in processed si daca da iesi de acolo, SAU(-o) daca nu ia toate fisierele cu .conf
# daca folosesti -o sau alte vrajeli printul implicit nu mai are loc
files=$(find /etc -path /etc/processed -prune -o -type f -name "*.conf" -print)

for f in $files; do
    #verifica sa aiba deprecated in ele
    if [ -r "$f" ] && grep -q "deprecated" "$f"; then
        #schimba deprecated si scrie schimbarile in processed
        sed 's |deprecated|updated|g' "$f" > "/etc/processed/$(echo "$f" | sed -E 's |^/etc/||; s |/|.|g' )"
    fi
done

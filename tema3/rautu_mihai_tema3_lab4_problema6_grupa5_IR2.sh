#!/bin/bash

files=$(find /projects -type f \( -name "*@*" -o -name '*$*' -o -name "*%*" \))

for f in $files; do
    # inlocuieste caracterele speciale (@, $, %) cu _ doar in numele fisierului
    new=$(echo "$f" | new=$(echo "$f" | sed -E ':a; s|[@$%]([^/]*)$|_\1|; ta')

    # redenumeste cu xargs si scrie in jurnal
    echo -e "$f\n$new" | xargs -d '\n' -n 2 mv && echo "$f -> $new" >> /projects/renamed_files.log
done

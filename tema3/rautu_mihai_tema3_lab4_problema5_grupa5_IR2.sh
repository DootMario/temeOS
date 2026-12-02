#!/bin/bash

# cauta fisierele care nu au fost accesate de 30+ zile
files=$(find "/tmp" -type f -atime +30 -name "*.tmp")

for f in $files; do
    # stergele (incearca) si daca merge
    # scriele (cu full path unde / e inlocuit de .) in log
    rm "$f" && echo "$(echo "$f" | sed -E 's |^/tmp/||; s |/|.|g')" >> "/tmp/deleted_files.log"
done

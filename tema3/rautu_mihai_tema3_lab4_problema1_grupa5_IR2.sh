#!/bin/bash
#
# sed -E ':a; s| ([^/]*)$|_\1|; ta'

casa="/home/user"

# se asigura ca avem directorul
mkdir -p "$casa/large_files"

# find doar in /home/user doar fisiere mai mari de 100Mb si separa inputul cu \0
# apoi seteaza IFS(internal file separator) la nimic -> \0 ca read sa ia cuvant cu cuvant chestiile cu spatiu date de read
# cand nu mai are ce citii read intoarce 1 in loc de 0 deci while se opreste
find $casa -maxdepth 1 -type f -size +100M -print0 |
while IFS= read -r -d '' f; do
    # folosesc sed ca sa scot spatiile din numele fisierelor
    # :a label
    # s|ce|cu ce| swap
    #  ([^/]*)$ spatiu urmat de ceva care nu incepe cu / de la finalul textului (capturat)
    # _\1 inlocuieste cu _ si prima chestie capturata
    # ta dute la labelul a doar daca a avut loc o schimbare (s|||) go to conditionat
    new=$(echo "$f" | sed -E ':a; s| ([^/]*)$|_\1|; ta')
    # muta si redenumeste simultat
    mv "$f" "$casa/large_files/$new"
done

#!/bin/bash

# cauta fisierele .log care nu sunt in sine fisierul unde scriem
files=$(find /var/log -type f -name "*.log" ! -name "critical_errors.log")

for f in $files; do
    # verificam ca putem citii fisierele gasite si daca da scriem erorile critice
    [ -r "$f" ] && sed -n '/CRITICAL/p' "$f" >> /var/log/critical_errors.log;
done

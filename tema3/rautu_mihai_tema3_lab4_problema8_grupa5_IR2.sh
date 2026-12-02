#!/bin/bash

file="test.txt"

echo -n "Order 4821 arrived today.
A cat slept while another cat purred.
Server LogEntry started cleanly.
Is this sentence ending with punctuation?
Call support at 123-456-7890 or 555-019-2834.
192.168.1.45 connection accepted from client.
Contact student@e-uvt.ro or admin@gmail.com for help.
Visit https://example.com and http://example.com for info.
ALERT SYSTEM READY for maintenance.
Incident recorded on 2026-11-29 in report.
" > "$file"

# potriveste liniile care contin exact 4 cifre consecutive
grep -E '\b[0-9]{4}\b' "$file"

# inlocuieste cuvantul cat cu dog
sed -E 's|\bcat\b|dog|g' "$file"

# potriveste liniile cu un cuvant care incepe cu litera mare si are cel putin 3 litere mici
grep -E '\b[A-Z][a-z]{3,}\b' "$file"

# potriveste liniile care se termina cu ., ! sau ?
grep -E '[.!?]$' "$file"

# inlocuieste numerele de telefon 123-456-7890 cu [PHONE]
sed -E 's|[0-9]{3}-[0-9]{3}-[0-9]{4}|[PHONE]|g' "$file"

# extrage liniile care incep cu o adresa IP valida (0-255)
octet="25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9][0-9]|[0-9]"
grep -E "^($octet)\\.($octet)\\.($octet)\\.($octet)\b" "$file"

# potriveste liniile cu email valid din domeniile cerute
grep -E '[a-zA-Z0-9._%+-]+@(e-uvt\.ro|yahoo\.ro|yahoo\.com|gmail\.ro|gmail\.com|outlook\.com)' "$file"

# inlocuieste http://example.com si https://example.com cu [LINK]
sed -E 's|https?://example\.com|[LINK]|g' "$file"

# potriveste liniile cu cuvinte doar din litere mari separate de spatii sau la capete de linie
grep -E '(^| )[A-Z]+( |$)' "$file"

# extrage liniile care contin date YYYY-MM-DD
grep -E '[0-9]{4}-[0-9]{2}-[0-9]{2}' "$file"

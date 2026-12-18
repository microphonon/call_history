#!/bin/bash
# From command line: ./cwops.sh with_qth.txt missing_qth.txt   (use appropriate call history files)
#   Prompts for names if they are not given on the command line.
#
#   First file  : Entry includes QTH, e.g. AA3B,Bud,242,Boyertown PA
#                 (First line in file is ignored)
#   Second file : Entry missing QTH, e.g. AA3B,Bud,242  (or AA3B,Bud,242,Boyertown PA,)
#                 (First line is copied through untouched)
#   Output file : New file has missing QTH data appended
#                 (CRLF line endings)
#   Dec 2026 WB2FKO with assistance from claud.ai

first="$1"
second="$2"
out="$3"

[ -z "$first" ]  && read -r -p "First file (complete data): " first
[ -z "$second" ] && read -r -p "Second file (to be updated): " second
[ -z "$out" ]    && read -r -p "Output file name: " out

for f in "$first" "$second"; do
    if [ ! -f "$f" ]; then
        echo "Error: file not found: $f"
        exit 1
    fi
done

if [ "$out" = "$first" ] || [ "$out" = "$second" ]; then
    echo "Error: output file must be different from the input files."
    exit 1
fi

awk -F, '
BEGIN { ORS = "\r\n" }                  # CRLF line endings on output

# Pass 1: store everything after the 3rd comma, keyed by callsign
NR==FNR {
    gsub(/\r/, "")
    if (FNR == 1) next                  # ignore the first line of the first file
    if (NF >= 4) {
        key = toupper($1)
        extra = $0
        sub(/^[^,]*,[^,]*,[^,]*,/, "", extra)
        map[key] = extra
    }
    next
}
# Pass 2, line 1: pass the header through untouched
FNR == 1 {
    gsub(/\r/, "")
    print $0
    next
}
# Pass 2, other lines: append to matching lines, ensuring exactly one comma
{
    gsub(/\r/, "")
    key = toupper($1)
    if (key in map) {
        line = $0
        sub(/[, \t]+$/, "", line)       # remove any trailing comma/whitespace
        print line "," map[key]
    } else {
        print $0                        # no match: leave unchanged
    }
}
' "$first" "$second" > "$out"

echo "Wrote $out"

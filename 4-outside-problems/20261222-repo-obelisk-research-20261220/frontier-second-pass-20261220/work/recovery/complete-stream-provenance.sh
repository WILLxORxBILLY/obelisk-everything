#!/bin/bash
# Run from any directory. Writes only compact name and status receipts here.
set -o pipefail
out="$(cd -- "$(dirname -- "$0")" && pwd)"
advance=0

scan() {
    local kind="$1" archive="$2"
    if [[ "$kind" == "consolidated" ]]; then
        /opt/homebrew/bin/zstd -q -dc --long=31 "$archive"
    else
        /bin/cat "$archive"
    fi | /usr/bin/tar -tf - 2> "$out/$kind-reproduction-tar-errors.txt" | LC_ALL=C awk '
    BEGIN { FS="\t" }
    {
        path=tolower($0)
        if (path ~ /reconciliation.*20261013|remaining.scope|open.items|548a48488369dd3a929c9d42f3df7f9a3f34175038ae5cdeaeefef7cc8587a88/)
            print NR "\t" $0
        if (index(path,"/objects/")) objects++
    }
    END {
        print "members\t" NR
        if (objects) print "object-member-paths\t" objects
    }
    ' > "$out/$kind-reproduction-scan.tsv"
    local stages=("${PIPESTATUS[@]}")
    printf '%s\n' "${stages[*]}" > "$out/$kind-reproduction-status.txt"
    local result
    for result in "${stages[@]}"; do
        if [[ "$result" != 0 ]]; then return 1; fi
    done
}

case "${1:-both}" in
    both|consolidated)
        scan consolidated /Volumes/Mini-Dump/CANONICLE-ARCHIVE-20261105/out-canonicle-pending/exported-trees.tar.zst || advance=1
        ;;
esac
case "${1:-both}" in
    both|obelisk-real)
        scan obelisk-real /Volumes/Mini-Dump/clean-break-staging/Obelisk_real.tar || advance=1
        ;;
esac
exit "$advance"

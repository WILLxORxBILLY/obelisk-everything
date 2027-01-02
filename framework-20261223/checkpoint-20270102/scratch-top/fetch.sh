cd /home/user/obelisk-everything; S=/tmp/claude-0/s/264500764425/scratchpad
P=5-conversations; 
g(){ d=$1; o=$2; mkdir -p $S/z/$o; git ls-tree -r HEAD "$d" | awk '/part-/{print $3, $4}' | while read h p; do echo "$h $S/z/$o/$(basename $p)"; done; }
{ g "$P/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip.parts" m; g "$P/20261222-codex-recovery-additions/new-in-1.69GB-version.zip.parts" a1; g "$P/20261222-codex-recovery-additions/new-in-3.26GB-version.zip.parts" a3; } > $S/z/list
xargs -P 8 -L 1 sh -c 'git cat-file blob $0 > $1' < $S/z/list
echo done

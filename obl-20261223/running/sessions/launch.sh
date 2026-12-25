#!/bin/bash
# Agent-written. launch.sh FOLDER COMPILER: lay out two private folders and one port. It launches nothing.
T=$1; HERE=$(cd "$(dirname "$0")" && pwd); [ -e "$T" ] && { echo "exists: $T"; exit 1; }
mkdir -p $T/one $T/two $T/port; cp "$2" $T/obl; cp $HERE/me.py $T/me.py
ME=. PORT=. OBL=. python3 -I - $T <<'P'
import sys,importlib.util; sys.dont_write_bytecode=True; T=sys.argv[1]; s=importlib.util.spec_from_file_location('me',T+'/me.py'); m=importlib.util.module_from_spec(s); s.loader.exec_module(m)
maj=lambda k:int(k.count('1')>=2)
for w,ks in (('one',['000','001','011']),('two',['101','110','010'])): open(f'{T}/{w}/memory.obl','w').write(m.birth([('p'+k,maj(k)) for k in ks]))
P
for w in one two; do printf '#!/bin/bash\nME=%s/%s PORT=%s/port OBL=%s/obl exec python3 -I %s/me.py "$@"\n' $T $w $T $T $T > $T/$w/me; chmod +x $T/$w/me; done

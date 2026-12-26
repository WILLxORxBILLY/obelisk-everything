#!/bin/bash
# Agent-written. launch.sh FOLDER COMPILER [compare|three|settled|limit|ring]: lay out two private folders and one port. It launches nothing.
T=$1; ROW=; [ "$3" = three ] || [ "$3" = settled ] || [ "$3" = limit ] || [ "$3" = ring ] && ROW=1; HERE=$(cd "$(dirname "$0")" && pwd); [ -e "$T" ] && { echo "exists: $T"; exit 1; }
mkdir -p $T/one $T/two $T/port; [ $ROW ] && mkdir -p $T/three $T/port2; [ "$3" = ring ] && mkdir -p $T/port3; cp "$2" $T/obl; cp $HERE/me.py $T/me.py
ME=. PORT=. OBL=. python3 -I - $T $3 <<'P'
import sys,importlib.util; sys.dont_write_bytecode=True; T=sys.argv[1]; s=importlib.util.spec_from_file_location('me',T+'/me.py'); m=importlib.util.module_from_spec(s); s.loader.exec_module(m)
maj=lambda k:int(k.count('1')>=2)
if 'compare' in sys.argv:
    # they hold how outputs compare, and no output. Together they have 000 001 011 100 101 110. No one has 010 and 111
    hold=(('one',['000 001','011 100','101 110']),('two',['001 011','100 101','000 011 101']))
elif 'three' in sys.argv:
    # two is in the middle. No two of them have one single output. All three have the same six
    hold=(('one',['000 001','011 100']),('two',['100 101','000 011 110']),('three',['101 110','001 011']))
elif 'limit' in sys.argv or 'ring' in sys.argv:
    # as three. Each state may hold at most 3 bits (LIMIT in the me files). In ring, one and three also share a port
    hold=(('one',['000 001','011 100']),('two',['100 101','000 011 110']),('three',['101 110','001 011']))
elif 'settled' in sys.argv:
    # as three, and two also holds how 010 and 111 compare. Still no two of them have an output. All three have all eight
    hold=(('one',['000 001','011 100']),('two',['100 101','000 011 110','000 010','110 111']),('three',['101 110','001 011']))
else: hold=(('one',['000','001','011']),('two',['101','110','010']))
def line(ks):
    out='p'+ks[0]
    for k in ks[1:]: out=f'other({out}, p{k})'
    return out
for w,L in hold: open(f'{T}/{w}/memory.obl','w').write(m.birth([(line(ks.split()),sum(map(maj,ks.split()))%2) for ks in L]))
P
for w in one two $([ $ROW ] && echo three); do
  P=$T/port; [ $ROW ] && { [ $w = two ] && P=a=$T/port,b=$T/port2; [ $w = three ] && P=$T/port2; }
  # a ring: each holds two ports, and calls them a and b. port is one and two, port2 is two and three, port3 is three and one
  [ "$3" = ring ] && { [ $w = one ] && P=a=$T/port,b=$T/port3; [ $w = two ] && P=a=$T/port2,b=$T/port; [ $w = three ] && P=a=$T/port3,b=$T/port2; }
  L=; [ "$3" = limit ] || [ "$3" = ring ] && L='LIMIT=3 '
  printf '#!/bin/bash\n%sME=%s/%s PORT=%s OBL=%s/obl exec python3 -I %s/me.py "$@"\n' "$L" $T $w $P $T $T > $T/$w/me; chmod +x $T/$w/me; done

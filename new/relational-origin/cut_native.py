"""Generate a proof obligation per actor on every target for a minimum cut."""
from pathlib import Path
base=Path('Return.obl').read_text().split('case oncea =')[0].splitlines()[1:]
out=[s.replace('model Return','model Crossing') for s in base]
names=['z','a','b','ab','c','ac','bc','abc','d','ad','bd','abd','cd','acd','bcd','abcd']
def read(label,domain):
    u,v,w,t=['compare('+p+','+domain+')' for p in 'badc']
    out.append(f'read {label} = other(other(change({u},{v}),change({w},{t})),other({v},other({w},{t})))')
read('before','start')
out.append('read zero = other(before,before)')
for i,a in enumerate(names[1:],1):
    domain='state'+a
    out.append('case '+domain+' = ['+','.join(f'turn({a},{v})' for v in names)+']')
    read('after'+a,domain)
    right=f'compare({a},start)' if i in {1,3,6,10,14} else 'zero'
    out.append(f'prove force(zero,0,other(other(before,after{a}),{right}),0)')
Path('Crossing.obl').write_text('\n'.join(out)+'\n')

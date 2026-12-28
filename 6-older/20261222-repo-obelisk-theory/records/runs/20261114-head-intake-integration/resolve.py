import sys,re
path=sys.argv[1]; modes=sys.argv[2].split(',')  # per hunk: ours|theirs|both
lines=open(path).read().split('\n')
out=[];i=0;h=0
while i<len(lines):
    l=lines[i]
    if l.startswith('<<<<<<< '):
        ours=[];theirs=[];i+=1
        while not lines[i].startswith('======='): ours.append(lines[i]);i+=1
        i+=1
        while not lines[i].startswith('>>>>>>> '): theirs.append(lines[i]);i+=1
        m=modes[h];h+=1
        out+= ours if m=='ours' else theirs if m=='theirs' else ours+theirs
    else: out.append(l)
    i+=1
assert h==len(modes),(h,modes)
open(path,'w').write('\n'.join(out))
print(path,'resolved',h)

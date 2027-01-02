from fixed import Fold,arr
from kit.build import Tree
from relation import *
from lift import load
import json,os
def compile_all(Y,inv):
    records={};bodies={}
    def emit(name,s,stats):
        prefix='__attribute__((noinline,noclone)) static P '+name+'(unsigned x,unsigned a){\n'
        bodies[name]=prefix+s+'\n}'
        records[name]=stats
    # Use the grade XOR and success bit to read a 3-bit correction.
    codes={}
    for i,y in enumerate(Y):
        m=((y>>47)^((i>>3)<<1))&31
        m=(m>>1)^(m&1)
        assert codes.setdefault(m,(i^inv[i])&7)==(i^inv[i])&7
    def augment(e):
        word=sum(v<<(4*j) for j,v in codes.items())
        assert max(codes)<16
        return 'uint64_t y='+e+';\nunsigned t=(((y>>48)^x)^((y>>47)&1))&15;\nreturn (P){y,(((y>>48)&1023)<<3) | (a^(('+hex(word)+'ULL>>(4*t))&7))};'
    for name,cls in [('tree',Tree),('one',Fold)]:
        s,p=cls().compile(name,Y)
        content=s.split('{\n',1)[1].split('return ')[0]
        emit(name,content+augment(s.split('return ')[1].split(';')[0]),p)
    for name,g,peer in [('peer',json.loads(Path(os.environ['PEER']).read_text()),True),('small',json.loads(Path('lifted/small.json').read_text()),False)]:
        ops=g['gates' if peer else 'nodes'];out=g['outputs' if peer else 'roots']
        z=['unsigned u0=0,u1=1,i=x*8+a;']+[f'unsigned u{j+2}=(i>>{j})&1;' for j in range(13)]
        for j,(op,b,c) in enumerate(ops,15):z.append(f'unsigned u{j}=u{b}'+('^' if op=='other' else '&')+f'u{c};')
        def join(v):return '|'.join(f'((uint64_t)u{j}<<{k})' for k,j in enumerate(v))
        emit(name,'\n'.join(z)+f'\nreturn (P){{{join(out[:64])},{join(out[64:])}}};',dict(nodes=len(ops)))
    emit('raw64','static const uint64_t z[]='+arr(Y)+';\n'+augment('z[x*8+a]'),dict(payload=len(Y)*8))
    emit('raw128','static const P z[]={'+','.join('{'+hex(y)+'ULL,'+str(i)+'}' for y,i in zip(Y,inv))+'};\nreturn z[x*8+a];',dict(payload=len(Y)*16))
    D,s,b=extract(Y)
    classes=list(dict.fromkeys(D));index=[classes.index(r) for r in D]
    base=[r[b] for r in classes];moves=[]
    for r in classes:
        x=D.index(r)
        for j,v in enumerate(r):
            u=v^r[b]
            assert u&((1<<47)-1)==0
            moves.append((u>>47)|(((j^inv[x*8+j])&7)<<17))
    for x,r in enumerate(D):
        for j,v in enumerate(r):
            u=moves[index[x]*8+j]
            assert (((u&131071)<<47)^base[index[x]]^(x<<s))==Y[x*8+j]
            assert (u>>17)^j==inv[x*8+j]&7
    abc=sorted(set(moves));assert len(abc)<=256
    for name in ('split','symbol'):
        z=[];bytes_used=0
        def table(k,W,bits):
            nonlocal bytes_used
            bytes_used+=len(W)*(bits//8)
            z.append(f'static const uint{bits}_t {k}[]='+arr(W)+';')
        table('id',index,8);table('base',base,64)
        if name=='split':table('movement',moves,32);expr='movement[j]'
        else:
            table('movement',abc,32);table('tags',[abc.index(u) for u in moves],8)
            expr='movement[tags[j]]'
        z.extend(['unsigned i=id[x],j=i*8+a;','uint64_t u='+expr+';',f'uint64_t y=((uint64_t)x<<{s})^base[i]^(u<<47);','return (P){y,(((y>>48)&1023)<<3)|(a^(u>>17))};'])
        emit(name,'\n'.join(z),dict(payload=bytes_used,alphabet=len(abc)))
    return bodies,records

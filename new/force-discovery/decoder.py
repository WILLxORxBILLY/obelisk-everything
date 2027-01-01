"""An explicit alternative resource model with one random access to static storage."""
from discover import *
import struct
def decode():
    c=Core();header,items,info=finite_source(c);c.p.stdin.close();assert c.p.wait()==0
    keys=range(1024)
    # No optimizer. The table is the decoder actually returned by 'covers'.
    # All 10 key bits are needed if invalid encodings must produce zero.
    s=header+'read key = '+str(list(keys))+'\nread joint = '+str([items.get(x,0) for x in keys])+'\nprove covers(key,joint)\n'
    r=native("Decoder",s)
    data=r["judgments"][0]["evidence"]["decoder"]
    assert len(data)==1024 and all(i==x and out==items.get(x,0) for x,(i,out) in enumerate(data))
    tab=[v for _,v in data]
    (OUT/'decoder.bin').write_bytes(struct.pack('<1024Q',*tab))
    witness=[]
    for i in range(10):
        x=next(x for x in keys if tab[x]!=tab[x^(1<<i)])
        witness.append([x,x^(1<<i)])
    dump('essential.json',witness)
    # Independent scalar reference on all keys, ordered by bit index.
    old=json.loads(read('generated/circuit.json'))
    for x,v in enumerate(tab):
        vals=[0,1]+bits(x,10)
        for op,a,b in old['nodes']:
            vals.append(vals[a]^vals[b] if op=='other' else vals[a]&vals[b])
        assert pack(vals[i] for i in old['roots'])==v
    print("decoder: 1024 x 8 bytes,",len(set(tab)),"distinct replies. All 10 input bits essential.")
if __name__=='__main__':decode()

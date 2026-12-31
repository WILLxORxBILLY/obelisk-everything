from pathlib import Path
import json
samples=['Suffix']
def replay(native=None):
    def bit(v,j):return v>>j&1
    def coord(p):return 1<<p["id"] if p["kind"]=="port" else p["coord"]
    def turn(x,v):
        parity=sum(bit(x,i)*bit(v,i^1) for i in range(10))%2
        return v^(x if parity else 0)
    cols={}
    for g in (3,4):
        for k in range(8):
            for m in range(4):
                v=(k+g*(m%2))%8+8*(m//2)
                u=sum(bit(v,i)<<(2*i) for i in range(4))
                row={'ones':1,'longer':int(g==4),'neighbor':m%2,'lift':m//2}
                for i in range(3):row['label'+str(i)]=bit(k,i)
                for i,a in [(0,'a'),(2,'c'),(3,'d')]:
                    x=2<<(2*i);w=turn(x^256,turn(x,u));z=turn(x,turn(x^256,w))
                    assert z==u and w==(u^(bit(v,i)<<8))
                    row['bit'+a]=bit(w,8);row['undo'+a]=bit(z,8);row['same'+a]=bit(z,2*i)
                for h,n in row.items():cols.setdefault(h,[]).append(n)
    if native:
        C=native['Suffix']
        assert {k:v for k,v in C.items() if type(v)==list}==cols
        for v in range(16):
            u=sum(bit(v,i)<<(2*i) for i in range(4))
            assert coord(C['u'+str(v)])==u
            for a,i in zip('acd',(0,2,3)):
                assert coord(C['put'+a+str(v)])==u^(bit(v,i)<<8)
                assert coord(C['back'+a+str(v)])==u
    packet=json.loads((Path(__file__).resolve().parents[2]/'reuse/cycle.json').read_text())
    for gap in range(16,256,16):
        j=(gap&-gap).bit_length()-1
        for i in range(512):
            block=[i,i^256,(i+gap)%512,((i+gap)%512)^256]
            assert len({(bit(v,j),bit(v,8))for v in block})==4
            assert sum(packet['F'][v]for v in block)%2==0
            if gap in (96,128):
                assert len({(bit(v,7),bit(v,8),bit(v,5))for v in block})==4
    print('Two-turn contacts, inverses, all 64 quotient cases, 15 x 512 active four-sets passed.')

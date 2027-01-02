from controller import dispatch
def run(program,move,read):
    bits=0;ans=[];gates=0;changes=0
    for t,q in enumerate(program):
        a=dispatch(q,bits)
        gates+=len(q['nodes']);changes+=q['ands']
        if 11<=a<=19:move(a-11)
        else:
            assert 1<=a<=10
            y=read(a-1);ans.append(y)
            if y!=1:
                bits|=1<<t
                if bits.bit_count()==4:return bytes(ans),gates,changes
    raise ValueError('incomplete')

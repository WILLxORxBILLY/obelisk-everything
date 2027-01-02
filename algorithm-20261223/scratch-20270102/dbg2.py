import sys
src=open('/home/user/obelisk-everything/algorithm-20261223/checks/quote_check.py').read()
src=src.split("for sec,block in blocks:\n    for q in quotes_in(block):")[0]
g={'__file__':'/home/user/obelisk-everything/algorithm-20261223/checks/quote_check.py'}
exec(compile(src,'qc','exec'),g)
for sec,blk in g['blocks']:
    if 'fails on the four named distinctions themselves' in blk:
        print(sec, repr(blk[:160])); r=g['refs_in'](blk); print('refs',r)
        nq=g['norm']('fails on the four named distinctions themselves')
        for x in r: print(x, g['found_in'](nq,g['text_of'](x)))
t=g['text_of']('DIR:minimum-recovery'); print(len(t)); k=t.find('four named distinctions'); print(k, repr(t[k-60:k+60]))
print(g['resolve_dir']('minimum-recovery'))

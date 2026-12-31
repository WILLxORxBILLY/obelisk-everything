from service import tag,Path
h=7
rows=[(u,d,s) for u in range(h) for d in [1,2] for s in [0,1]]
f=tag(h,2)['tags']
vals=dict(start=[u for u,d,s in rows],delay=[d for u,d,s in rows],
          phase=[(u+2*d*s)%h for u,d,s in rows],
          receipt=[f[u] for u,d,s in rows],small=[f[u]%3 for u,d,s in rows],
          returned=[1-s for u,d,s in rows])
lines=['model Token { case 28 }']+[f'read {k} = {v}' for k,v in vals.items()]
lines+=['prove covers([receipt,phase],returned)','refute covers([small,phase,delay],returned)',
        'refute covers([phase,delay],returned)','refute covers([receipt,delay],returned)',
        'prove covers([start,phase],returned)','prove covers([receipt,phase],start)',
        'prove covers(start,receipt)']
Path('native/Token.obl').write_text('\n'.join(lines)+'\n')

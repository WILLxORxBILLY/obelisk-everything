"""Apply the Report 11 interval optimizer to the calibrated ranker."""
from couple import *
def cuts():
    old=prior('space.py')
    old.machine=sys.modules['machine']
    return {op:old.optimum(old.lifetime('Typed',op)) for op in ['Join','Split']}
def derive(dest):
    opts=cuts()
    rows=[]
    for op in opts:
        n,w=program(op,{k:o[0] for k,o in opts.items()})
        row,kw=ledger('Typed',op,n,w)
        assert n==157+max(v[1] for v in opts.values())
        rows.append(dict(**row,**{k:v for k,v in kw.items() if k!='module'}))
    table(dest/'compact.csv',rows)
    (dest/'cuts.json').write_text(json.dumps(opts,indent=2)+'\n')
def arm(op):
    cuts=json.loads((DATA/'cuts.json').read_text())
    return program(op,{k:o[0] for k,o in cuts.items()})
def native(exe,record):
    import access
    for op in ['Join','Split']:
        access.program=arm
        try:n=trial(Tree(*ALT),op)
        finally:access.program=program
        run(n,'Compact'+op,exe,ROOT/'native/live',record)
if __name__=='__main__':
    if sys.argv[1]=='--derive':derive(Path(sys.argv[2]))
    else:native(sys.argv[1],'--record' in sys.argv)

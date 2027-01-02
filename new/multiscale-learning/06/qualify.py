"""Generate blank bench sheets or check a completed run. No inferred observations."""
from itertools import product
from pathlib import Path
import csv,json,math,sys
bits=[''.join(w) for w in product('01',repeat=3)]
tour=['000','110','001','000']
def xor(*w):return str(sum(map(int,w))%2)
def scan(w):return ''.join(xor(*w[:k]) for k in [1,2,3])
def program(u,e='000',miss=-1,old='000'):
    x,y,t=u
    n=old[0] if miss==0 else xor(int(x)*int(y),e[0])
    d=old[1] if miss==1 else xor(n,t,e[1])
    r=old[2] if miss==2 else xor(n,d,e[2])
    return n+d+r
def request():
    for i,u in enumerate(tour):yield 'cal'+str(i),u,'J9 J10 J11 J14 J15'
    for u in bits:
        yield 'run'+u,u,'J9 J10 J11 J14 J15'
        for i,k in enumerate('NDR'):
            yield 'flip'+k+u,'---','J8 '+k+xor(1,program(u)[i])+' then J15'
            yield 'fix'+k+u,'---',['J12','J13','J11'][i]+' J14 J15'
    yield 'hold','---','J14 J15 after >=3600 seconds disconnected'
def desired(name,e):
    if name.startswith('cal'):w=program(tour[int(name[-1])],e)
    else:
        w=program('111' if name=='hold' else name[-3:])
        if name.startswith('flip'):
            i='NDR'.index(name[4])
            return '-',w[:i]+xor(1,w[i])+w[i+1:]
    return scan(w),w
def need(condition,label):
    if not condition:raise ValueError(label)
def item_rows():
    for k in 'NDR':
        for pin in ['1-5','10-6']:
            yield k+' coil '+pin,112.5,137.5,'ohm'
        for pair in ['3-2','8-9','3-4','8-7']:
            yield k+' closed '+pair,0,.15,'ohm'
    for i in range(6):yield 'R'+str(i+1),1782,1818,'ohm'
    for i in range(16):yield 'cap '+str(i+1),0,.05,'ohm'
    for k in 'NDR':
        for b in '01':
            for q,lo,hi,unit in [
                ('source low',5.16,5.20,'V'),('source high',5.16,5.20,'V'),
                ('coil low',5,5.25,'V'),('coil high',5,5.25,'V'),('continuous plateau',15,25,'ms'),
                ('loop',0,3,'ohm'),('peak feed',0,53,'mA'),('settle after break',0,100,'ms'),
                ('pair max abs',0,18,'V')]:
                yield k+b+' '+q,lo,hi,unit
    yield 'hold',3600,1e9,'s'
def sheet(filename,cols,rows):
    with open(filename,'w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(cols)
        w.writerows(rows)
def blank():
    sheet('logic.csv',['id','xyt','sequence','J14','J15','trace'],
        [r+('','','') for r in request()])
    sheet('parts.csv',['item','min','max','unit','reading','uncertainty','trace'],
        [r+('','','') for r in item_rows()])
def validate(rows,parts):
    errors=[]
    def evidence(r):
        name=r['trace']
        need(len(name)>0 and Path(name).is_file() and Path(name).stat().st_size>0,'missing trace '+name)
    for (label,a,b,unit),r in zip(item_rows(),parts,strict=True):
        need(r['item']==label and r['unit']==unit,label)
        v,u=float(r['reading']),float(r['uncertainty'])
        need(math.isfinite(v) and u>0 and a<=v-u<=v+u<=b,label)
        evidence(r)
    for i,(req,r) in enumerate(zip(request(),rows,strict=True)):
        need((r['id'],r['xyt'],r['sequence'])==req,req)
        if not i:
            e=r['J14']
            need(e in bits,'bad calibration')
        if (r['J14'],r['J15'])!=desired(req[0],e):errors.append(req[0])
        evidence(r)
    need(not errors,errors)
    return 'Record checks passed. Inspect traces and instrument provenance separately. Initial trim flips '+e
def selftest():
    # Enumeration independent of Lean and of ideal unknown winding order.
    faults=masked=stuck=0
    for e,initial in product(bits,repeat=2):
        a=initial
        words=[program(u,e) for u in tour]
        assert scan(words[0])==e
        for i in range(3):
            assert {w[i]+v[i] for w,v in zip(words,words[1:])}>={'01','10'}
            for b in '01':
                assert any(w[i]!=b for w in words)
                stuck+=1
        for u,w in zip(tour,words):
            for i in range(3):
                f=program(u,e,i,a)
                if w[i]==a[i]:
                    assert f==w
                    masked+=1
                else:
                    assert scan(f)!=scan(w)
                    faults+=1
            a=w
    # A permanent error can impersonate a different trim if only 000 is tested.
    assert scan(program('000','000',0,'100'))==scan(program('000','100'))
    # A wrong unqueried throw can be invisible even through the tour.
    assert all(program(u)[2]=='1' for u in tour if scan(program(u))[1]=='1')
    # Test parser with ephemeral software fixtures, never save as bench data.
    rows=[dict(id=n,xyt=u,sequence=s,J14=desired(n,'101')[0],J15=desired(n,'101')[1],trace=__file__) for n,u,s in request()]
    parts=[dict(item=k,unit=unit,reading=(a+b)/2,uncertainty=(b-a)/10,trace=__file__) for k,a,b,unit in item_rows()]
    assert '101' in validate(rows,parts)
    for target,field,val in [(rows[0],'J14',''),(rows[5],'J15','blank'),(rows[-1],'trace',''),(parts[0],'reading',99),(parts[-1],'uncertainty',0)]:
        was=target[field]
        target[field]=val
        try:validate(rows,parts)
        except ValueError:pass
        else:raise AssertionError(field)
        target[field]=was
    return dict(scope='software self-test only',orientations=8,starts=8,observable_misses=faults,
                no_change_misses=masked,stuck_cell_checks=stuck,logic_rows=len(rows),measurement_rows=len(parts))
if __name__=='__main__':
    if sys.argv[1:]==['blank']:blank()
    elif sys.argv[1:]==['test']:print(json.dumps(selftest(),indent=2))
    elif len(sys.argv)==3:
        print(validate(csv.DictReader(open(sys.argv[1])),csv.DictReader(open(sys.argv[2]))))
    else:raise SystemExit('qualify.py blank | test | logic.csv parts.csv')

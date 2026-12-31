from turns import *

def write_obl(name,lines):Path('native',name+'.obl').write_text('\n'.join(lines)+'\n')
def chain(v,x,y):return f'turn({v},turn({x},turn({v},{y})))'
def combine(v):return reduce(lambda a,b:f'other({a},{b})',v)
def trial():
    W=json.loads(Path('data/cohort.json').read_text())
    ports=[1,2,4,8,14,13,11,7,16,32,64,128]
    matrix=[[B(v,w) for w in ports] for v in ports]
    lines=['model Echo {',' port ['+','.join(f'p{i}' for i in ports)+']',' compare = '+str(matrix),'}',
           'allp = '+combine(['p16','p32','p64','p128']),
           'read zero = '+str([0]*8),'read truth = '+str([r['tag'] for r in W])]
    def test(n,y):
        vals=[];undos=[]
        for r in W:
            active=[f'p{v}' for i,v in enumerate(frames[r['frame']]) if (r['mask']>>i)&1]
            vals.append(combine([f'other({y},'+chain(v,'allp',y)+')' for v in active]))
            undos.append(combine([f'other({y},'+chain(v,'allp',chain(v,'allp',y))+')' for v in active]))
        lines.extend(['case signal'+n+' = ['+','.join(vals)+']',
                      'read value'+n+' = compare(allp,signal'+n+')',
                      'case back'+n+' = ['+','.join(undos)+']',
                      'read returned'+n+' = compare(allp,back'+n+')'])
    test('X','p16');test('Y','p64');test('Z','other(p16,p64)')
    lines+=['read parity = other(valueX,valueY)','read previous = other(parity,valueY)',
            'refute covers(valueX,truth)','refute covers(valueY,truth)',
            'prove force(zero,0,other(valueZ,truth),0)',
            'prove force(zero,0,other(parity,truth),0)',
            'refute covers(parity,valueX)','prove force(zero,0,other(previous,valueX),0)',
            'prove force(zero,0,returnedX,0)','prove force(zero,0,returnedY,0)','prove force(zero,0,returnedZ,0)']
    write_obl('Echo',lines)
    # Four authentic vs cloned paths. Same numerical response on a copy does not establish incidence.
    lines=['model Route { case 8 }','read h = [0,1,2,3,0,1,2,3]',
           'read first = [0,0,1,1,0,0,1,1]','read second = [0,1,0,1,0,1,0,1]',
           'read live = [1,1,1,1,0,0,0,0]','read receipt = other(first,second)',
           'read release = change(live,receipt)','refute covers([first,second],live)',
           'refute covers(receipt,h)','prove covers([receipt,second],h)',
           'refute covers([first,second],release)','prove covers([receipt,live],release)']
    write_obl('Route',lines)
if __name__=='__main__':trial()

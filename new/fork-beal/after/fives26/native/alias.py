"""A one-product saving passing the entire calibration and falsified on one legal row."""
import sys,re
from itertools import product
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from five import array,expected,ingest,path26,rows,run,save,source,tape

witness=[0,1,0,0,0,1,0,0,0,0]
extended=rows+[witness]
assert ingest(path26,tape(witness))==witness and witness not in rows
assert all((z[0]^z[1])&1==0 for z in rows)
assert (witness[0]^witness[1])&witness[5]&1
def control():
    text=source(extended).split('read target =')[0]
    assert text.count('read w975 = change(w4,w20)\n')==1
    assert re.findall(r'.*\bw975\b.*',text)==['read w975 = change(w4,w20)','read y938 = w975']
    assert 'read w130 = change(w0,w20)\n' in text and 'read y938 = w975\n' in text
    text=text.replace('model TwoFives','model Alias').replace('read w975 = change(w4,w20)','read w975 = w130')
    return text+'\n'.join([
        'read held = '+array([0]*256+[1]),
        'read wanted = '+array(z[1]&z[5]&1 for z in extended),
        'read wrong = other(y938,wanted)',
        'prove force(held,0,wrong,0)',
        'prove force(held,1,wrong,1)',
        'prove force(zero,0,wrong,"free")',
    ])+'\n'
def main(exe):
    values,rec=run(exe,'Alias',control())
    assert rec['cost']['change']==rec['cost']['checker']==4453
    Y=[values['y%d'%i]for i in range(4488)]
    bad=[(j,k) for j,z in enumerate(extended)for k,v in enumerate(expected(z))if Y[k][j]!=v]
    assert bad==[(256,938)] and values['wrong']==[0]*256+[1]
    assert expected(witness)[938]==1 and Y[938][256]==0
    print('PASS 4453 products on all 256 calibration rows, 4488 outputs')
    print('FAIL as expected on one legal extra case, index 256, only mismatch y938, wanted 1 got 0')
    failed=sum((x^y)&z for x,y,z in product(range(2),repeat=3)) << 37
    assert failed==1<<38
    print('full assignment mismatch count from the three bits',failed)
    print('witness',witness,'spellings',tape(witness))
    save('alias.json',dict(native=rec,cells=witness,tape=tape(witness),mismatch=bad,full_mismatch=failed))
if __name__=='__main__':main(Path(sys.argv[1]).resolve())

import re
def fold(s):
 m=re.fullmatch(r'(word \w+ = )enact\((.*)\)',s)
 if not m:return s
 a=re.findall(r'enact\([^)]*\)|\w+',m[2])
 assert ','.join(a)==m[2]
 while len(a)>2:a[:2]=[f'enact({a[0]},{a[1]})']
 return m[1]+'enact('+','.join(a)+')'
from pathlib import Path
import sys,os,json,base64,gzip,subprocess,tempfile,hashlib
sys.path[:0]=[os.getcwd(),str(Path('../../closure21').resolve())]
from native import array,run,save
from source import states,tests,H
def source(f):
    return subprocess.check_output(['git','-C',sys.argv[1],'show','1f86809486d83a35fc0c2828353fcb285ba6edd9:new/joint-acquisition-frontier/core-concordance-v1/'+f])
assert source('receipt.json')==Path('receipt.json').read_bytes()
exe=Path(sys.argv[2])
evidence={}
for name in ['StateGeometry','LocalGeometry']:
    raw=gzip.decompress(base64.b64decode(source(name+'.obl.gz.b64'))).decode()
    pos=[m.start()for m in re.finditer('^model ',raw,re.M)]+[len(raw)]
    assert len(pos)==3
    def fails(txt,msg):
        with tempfile.TemporaryDirectory()as tmp:
            f=Path(tmp)/'peer.obl';f.write_text(txt)
            x=subprocess.run([exe,'check',f],capture_output=True)
            assert x.returncode!=0 and msg in x.stderr.decode(),x.stderr[:240]
    fails(raw,'reserved 32-word dictionary')
    for i in range(2):
        original=raw[pos[i]:pos[i+1]]
        text='\n'.join(map(fold,original.splitlines()))+'\n'
        if text!=original:fails(original,'expects 1..=3 arguments')
        print(name,i,'regrouped',sum(a!=b for a,b in zip(original.splitlines(),text.splitlines())),flush=True)
        # Keep compiler products transient. The input is always the pinned bytes.
        here=Path.cwd()
        with tempfile.TemporaryDirectory()as tmp:
            os.chdir(tmp)
            Path('Part.obl').write_text(text)
            values,r=run(exe,'Part',text)
            os.chdir(here)
        if name=='LocalGeometry'and not i:
            for k,a in values.items():
                if k.startswith('ax'):
                    idx=int(k[2:])
                    assert a==[1+(0 if idx not in b else 1-2*b[idx])for b in map(dict,sorted(states))]
        evidence[name+str(i)]=dict(input=hashlib.sha256(original.encode()).hexdigest(),compiled=r['sha256'],goals=len(r['judgments']))
assert sum(a['goals']for a in evidence.values())==2426
save('peer.json',evidence)

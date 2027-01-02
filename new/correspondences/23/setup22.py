import sys,pathlib,subprocess,json,os,hashlib,tempfile
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from control import *
# Name results by their intended mask, audit all preparations below.
PRE=[(3,1,2),(5,1,4),(48,16,32),(10,2,8),(58,10,48),(192,64,128),(197,5,192),(160,32,128),(x:=act(E,8,192),8,192),(104,160,x),(12,4,8),(80,16,64),(172,12,160),(252,80,172)]
def signed(g):
    def pulse(a,x,inverse=False):
        if not b(g,a&255,x&255):return x
        eta=sum(parity(x&((row&((1<<i)-1))|(1<<i)))for i,row in enumerate(g)if a>>i&1)
        return a^x^(((eta+inverse)&1)<<8)
    R={1<<i:1<<i for i in range(8)}
    for t,a,x in PRE:
        R[t]=pulse(R[a],R[x]);assert R[t]&255==t
    return R,pulse
def run(code,neg):
    if neg:code=code.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory()as t:
        p=pathlib.Path(t)/'Boundary.obl';p.write_bytes(code)
        r=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
        assert r.stdout,r.stderr[:300]
        result=json.loads(r.stdout)['payload']
        assert result['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        rows=result['result']['judgments']
        bad=[i for i,a in enumerate(rows)if not a['satisfied']]
        assert bad==([8]if neg else [])and r.returncode==2*neg,(r.returncode,bad)
        print('Rust exit',r.returncode,len(rows),'judgments. Failed',bad)

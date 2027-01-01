"""Rust service replay without the optional live interpreter callback."""
from pathlib import Path
import argparse, hashlib, json, shutil, subprocess as sp, tempfile
HERE=Path(__file__).resolve().parent

def run():
    with tempfile.TemporaryDirectory() as d:
        path=Path(d).resolve()
        binary=path/'service'
        sp.run(['rustc','--edition=2021','-Dwarnings','-C','overflow-checks=yes','-O',str(HERE/'service.rs'),'-o',binary],check=True)
        out=sp.check_output([binary])
        data=sp.check_output([binary,'--traces'])
        records=[json.loads(s) for s in data.splitlines()]
        assert len(records)==len(set((r['bank'],r['word'],r['tx'],r['w']) for r in records))==352
        for r in records:
            f=r['forward']; rev=r['inverse']
            assert len(f)==len(rev)==9
            assert ''.join(chr(65+z[0]) for z in f)==r['word'] and f[4][4]==0 and f[4][7]!=f[4][10]
            assert all(z==v[:5]+v[8:11]+v[5:8]+v[11:] for z,v in zip(f,reversed(rev)))
            assert r['rel']==r['p']^r['tx']^r['w'] and r['time']==r['p']^r['tx']
        out+=('Canonical traces SHA-256 '+hashlib.sha256(data).hexdigest()+'\n').encode()
        unit=path/'unit'; unit.mkdir()
        shutil.copy(HERE.parent/'controller.tsv',path)
        source=(HERE/'service.rs').read_text()
        for tag,cmd in [('E0382','let t=g.offer(4); let _=t.commit(); let _=t.commit();'),
                        ('E0061','let _=g.pop(4);'),
                        ('E0499','let t=g.offer(4); let _=g.pop(); let _=t.commit();')]:
            (unit/'check.rs').write_text(source+'\nfn misuse(g:&mut Gate) { '+cmd+' }\n')
            res=sp.run(['rustc','--edition=2021','--emit=metadata','check.rs'],cwd=unit,capture_output=True)
            assert res.returncode and ('error['+tag+']').encode() in res.stderr, res.stderr.decode()
            out+=(tag+' correctly rejected '+cmd+'\n').encode()
        return out
if __name__=='__main__':
    if not __debug__: raise RuntimeError('Use assertions')
    p=argparse.ArgumentParser()
    p.add_argument('--write',action='store_true')
    args=p.parse_args()
    data=run()
    f=HERE/'rust.log'
    if args.write:f.write_bytes(data)
    assert f.read_bytes()==data
    print(data.decode(),end='')

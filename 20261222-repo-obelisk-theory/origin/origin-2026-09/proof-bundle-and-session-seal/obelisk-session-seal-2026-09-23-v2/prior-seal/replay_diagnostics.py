"""Replay preserved synthetic diagnostics without modifying the sealed packet.

Requires SymPy; use an existing compatible Python environment. Outputs go to a
fresh temporary directory. This does not execute the original audit's
machine-specific recovery or live-repository verification scripts.
"""
from pathlib import Path
import contextlib,io,json,tempfile

def main():
    root=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix='obelisk-seal-diagnostics-') as td:
        temp=Path(td)
        parent=root/'audit/parent-diagnostics.py'
        with contextlib.redirect_stdout(io.StringIO()):
            exec(compile(parent.read_text(),str(parent),'exec'),{'__name__':'__main__','__file__':str(temp/'parent-diagnostics.py')})
        p=json.loads((temp/'parent-diagnostics.json').read_text())
        assert p==json.loads((root/'audit/parent-diagnostics.json').read_text())
        child=root/'audit/math-review/diagnostics.py'
        code=child.read_text()
        old='out = "/Users/founder/.hermes/tmp/obelisk-155232187-audit/math-review/diagnostics.json"'
        assert code.count(old)==1
        code=code.replace(old,'out = '+repr(str(temp/'math-diagnostics.json')))
        with contextlib.redirect_stdout(io.StringIO()):
            exec(compile(code,str(child),'exec'),{'__name__':'__main__','__file__':str(temp/'math-diagnostics.py')})
        c=json.loads((temp/'math-diagnostics.json').read_text())
        assert c==json.loads((root/'audit/math-review/diagnostics.json').read_text())
        print(json.dumps({'status':'PASS_DIAGNOSTIC_REPLAY','parent_checks':len(p['checks']),'independent_checks':len([k for k in c if k.startswith('D')]),'sealed_files_modified':False,'scope':'Exact synthetic diagnostic replay, not a proof or observation of the social theory.'},indent=2))
if __name__=='__main__': main()

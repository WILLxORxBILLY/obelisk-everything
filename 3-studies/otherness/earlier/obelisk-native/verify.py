"""Replay the standalone Obelisk proofs and exact checks with no repository edits."""
from pathlib import Path
import os
import sys
from subprocess import run, PIPE
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
REPO = Path(os.environ.get("OBELISK_REPO", HERE.parent.parent / "obelisk-v6")).resolve()


def check(command, cwd, log, env, skip_banner=False, data=None):
    p = run(command, cwd=cwd, env=env, stdout=PIPE, stderr=PIPE, input=data, text=True)
    expected = (cwd / log).read_text()
    if skip_banner:
        expected = expected.split("\n", 1)[1]
    if p.returncode or p.stdout != expected or 'sorryAx' in p.stdout:
        raise SystemExit(f"{log} did not replay\n{p.stderr}\n{p.stdout}")
    print((cwd / log).relative_to(HERE), "OK", flush=True)


def main():
    env = os.environ.copy()
    with TemporaryDirectory(prefix='native-lean-') as tmp:
        paths = [Path(tmp), REPO / '.lake/build/lib/lean']
        paths.extend(sorted((REPO / '.lake/packages').glob('*/.lake/build/lib/lean')))
        env['LEAN_PATH'] = os.pathsep.join(map(str, paths))
        for name in ['Pairs','Endpoint','Overlap','FormOverlap','Inevitable','OneSite','TwoSides','triality/Triality','Phase','Join']:
            out = Path(name).name
            cmd = ['lean','-j2','-DwarningAsError=true','-o',str(Path(tmp)/(out+'.olean')),out+'.lean']
            check(cmd, (HERE / name).parent, out+'.log', env, out=='Triality')
    for name in ['evidence','switch','triality/replay','solver/check','solver/width','profiles/check']:
        out = Path(name).name
        check([sys.executable, '-B',out+'.py'], (HERE / name).parent, out+'.log', env)
    check([sys.executable,'-B','repair.py','--check'], HERE, 'repair.log', env)
    check([sys.executable,'-B','records.py'], HERE, 'case.log', env, data=(HERE/'case.json').read_text())
    print("All ten Lean files and eight Python replays passed.")


if __name__ == '__main__':
    main()

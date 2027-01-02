"""Rerun every check in this folder and compare each output with its saved log (Dec 25, mine).

Usage:  python3 -I run_all.py          the fast checks (about 10 minutes in all)
        python3 -I run_all.py --full   also the slow parts of index_replays.py (adds about 10 minutes)

Each script runs with python3 -I in a fresh temporary folder outside the repo, so nothing is written into the
collection. Timing figures are ignored in the comparison. A check that prints different results from its saved log
is reported as CHANGED, with the first differing lines. Nothing from the collection itself is run: the .obl files
are only read as text by obl_eval.py, obl_eval2.py and obl_walks.py."""
import os, re, sys, subprocess, tempfile, difflib, time
HERE=os.path.dirname(os.path.abspath(__file__))
CHECKS=[('algorithm_check.py','algorithm_check.log',[]),
        ('replay_check.py','replay_check.log',[]),
        ('index_replays.py','index_replays.log',[]),
        ('obl_judgments.py','obl_judgments.log',[]),
        ('obl_walks.py','obl_walks.log',[]),
        ('obl_eval.py','obl_eval.log',[]),
        ('obl_eval_control.py','obl_eval_control.log',[]),
        ('obl_eval2.py','obl_eval2.log',[]),
        ('obl_eval2_control.py','obl_eval2_control.log',[]),
        ('lean_audit.py','lean_audit.log',[]),
        ('study_index_check.py','study_index_check.log',[]),
        ('forced_replays.py','forced_replays.log',[]),
        ('obl_tightness.py','obl_tightness.log',[]),
        ('braid_q8.py','braid_q8.log',[]),
        ('produce_count.py','produce_count.log',[]),
        ('fusion_domains.py','fusion_domains.log',[]),
        ('realize_check.py','realize_check.log',[]),
        ('clockfree_exhaustive.py','clockfree_exhaustive.log',[]),
        ('hc4_dT_linear.py','hc4_dT_linear.log',[]),
        ('row_map.py','row_map.log',[]),
        ('beal_checks.py','beal_checks.log',[]),
        ('beal_strict_f18.py','beal_strict_f18.log',[]),
        ('blueprint_checks.py','blueprint_checks.log',[]),
        ('beal_f18_dynamics.py','beal_f18_dynamics.log',[]),
        ('beal_arithmetic.py','beal_arithmetic.log',[]),
        ('fork_checks.py','fork_checks.log',[]),
        ('beal_symplectic.py','beal_symplectic.log',[]),
        ('transcript_obl.py','transcript_obl.log',[]),
        ('../joint-closure/cover_replay.py','../joint-closure/cover_replay.log',[]),
        ('../joint-closure/native_comparator.py','../joint-closure/native_comparator.log',[]),
        ('../joint-closure/battery.py','../joint-closure/battery.log',[]),
        ('../joint-closure/r19_tape.py','../joint-closure/r19_tape.log',[]),
        ('../joint-closure/enum5_check.py','../joint-closure/enum5_check.log',[]),
        ('../joint-closure/enum6_check.py','../joint-closure/enum6_check.log',[]),
        ('../joint-closure/b20_checks.py','../joint-closure/b20_checks.log',[]),
        ('../joint-closure/quantum_frontier.py','../joint-closure/quantum_frontier.log',[]),
        ('../joint-closure/pfaffian_sign.py','../joint-closure/pfaffian_sign.log',[]),
        ('../joint-closure/universality.py','../joint-closure/universality.log',[]),
        ('../joint-closure/compile_cost.py','../joint-closure/compile_cost.log',[]),
        ('../joint-closure/native_charts.py','../joint-closure/native_charts.log',[]),
        ('../joint-closure/native_radical.py','../joint-closure/native_radical.log',[]),
        ('../joint-closure/counts_boundary.py','../joint-closure/counts_boundary.log',[]),
        ('../joint-closure/peer_checks.py','../joint-closure/peer_checks.log',[]),
        ('../joint-closure/ledger_check.py','../joint-closure/ledger_check.log',[]),
        ('../joint-closure/plates.py','../joint-closure/plates.log',[]),
        ('../joint-closure/atlas.py','../joint-closure/atlas.log',[])]
def norm(text):
    out=[]
    for line in text.splitlines():
        line=re.sub(r'\btime \d+(\.\d+)?','time X',line)
        line=re.sub(r'\d+(\.\d+)?s\b','Xs',line)
        out.append(line.rstrip())
    while out and not out[-1]: out.pop()
    return out
def saved(log):
    t=open(os.path.join(HERE,log)).read()
    # index_replays.log keeps the recorded --full runs after this marker; they are compared only with --full
    return t.split('\n== 1 (full run')[0] if log=='index_replays.log' else t
full='--full' in sys.argv
ok=True
with tempfile.TemporaryDirectory() as tmp:
    for script,log,args in CHECKS:
        t0=time.time()
        a=args+(['--full'] if (full and script=='index_replays.py') else [])
        r=subprocess.run([sys.executable,'-I',os.path.join(HERE,script)]+a,cwd=tmp,capture_output=True,text=True,timeout=3600)
        got=norm(r.stdout+r.stderr)
        want=norm(saved(log))
        if full and script=='index_replays.py':
            # the full run prints the slow results in place; check that each recorded slow result appears in it
            recorded=open(os.path.join(HERE,log)).read().split('\n== 1 (full run')[1]
            keys=[l.strip() for l in norm(recorded) if l.strip() and not l.startswith(('==','[exited'))]
            same=all(any(k in g for g in got) for k in keys)
        else:
            same=(got==want)
        print(f"{'SAME   ' if same else 'CHANGED'} {script:24s} {time.time()-t0:6.0f}s")
        if not same:
            ok=False
            for d in list(difflib.unified_diff(want,got,'saved log','this run',lineterm='',n=0))[:12]: print('    ',d[:160])
# my own Lean proofs, if a Lean 4 toolchain is installed (elan, leanprover/lean4:v4.15.0)
lean=os.path.expanduser('~/.elan/bin/lean')
if os.path.exists(lean):
    r=subprocess.run([lean,os.path.join(HERE,'lean','Chain.lean')],capture_output=True,text=True,timeout=1200)
    same=norm(r.stdout+r.stderr)==norm(open(os.path.join(HERE,'lean','Chain.log')).read())
    print(f"{'SAME   ' if same else 'CHANGED'} lean/Chain.lean")
    ok&=same
else: print("SKIPPED lean/Chain.lean (no Lean toolchain; install with elan, toolchain leanprover/lean4:v4.15.0)")
# my second Lean file needs core Lean 4.36.0 (for grind); elan installs it as toolchain leanprover/lean4:v4.36.0
lean436=os.path.expanduser('~/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean')
for name in ('NoIdle','Witness'):
    if os.path.exists(lean436):
        r=subprocess.run([lean436,os.path.join(HERE,'lean',name+'.lean')],capture_output=True,text=True,timeout=1200)
        same=norm(r.stdout+r.stderr)==norm(open(os.path.join(HERE,'lean',name+'.log')).read())
        print(f"{'SAME   ' if same else 'CHANGED'} lean/{name}.lean")
        ok&=same
    else: print(f"SKIPPED lean/{name}.lean (needs toolchain leanprover/lean4:v4.36.0)")
# the dependency map of Chain.lean (needs the same toolchain)
if os.path.exists(lean):
    r=subprocess.run([sys.executable,'-I',os.path.join(HERE,'lean_deps.py')],capture_output=True,text=True,timeout=1800)
    same=norm(r.stdout)==norm(open(os.path.join(HERE,'lean','Deps.log')).read()+open(os.path.join(HERE,'lean','Hyps.log')).read())
    print(f"{'SAME   ' if same else 'CHANGED'} lean_deps.py (lean/Deps.log, lean/Hyps.log)")
    ok&=same
print("ALL SAME" if ok else "SOME CHECKS CHANGED: read the differences above")

import subprocess, os, shutil, re
repos = ['[home]/Developer/billy', '[home]/Developer/boyd-jeff', '[home]/Developer/job-hunt-system']
SECRET = re.compile(rb'em_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{20,}|glpat-[A-Za-z0-9_-]{16,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|xox[bp]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,}')
for r in repos:
    name = os.path.basename(r); idx = f'/tmp/obl-save/idx-{name}'
    env = dict(os.environ, GIT_INDEX_FILE=idx)
    def g(*a, e=None, inp=None):
        p = subprocess.run(['git', '-C', r] + list(a), capture_output=True, env=e or os.environ, input=inp)
        if p.returncode: raise RuntimeError(p.stderr.decode()[:300])
        return p.stdout.decode().strip()
    if g('branch', '--list', 'save/20270102'): print(name, ': save/20270102 already exists, skipped'); continue
    shutil.copy(os.path.join(r, '.git', 'index'), idx)
    g('add', '-A', e=env)
    tree = g('write-tree', e=env)
    head = g('rev-parse', 'HEAD')
    if tree == g('rev-parse', 'HEAD^{tree}'): print(name, ': nothing uncommitted'); continue
    commit = g('commit-tree', tree, '-p', head, '-m', 'Save snapshot 2027-01-02: all uncommitted and untracked work at the time of the save (working tree, index and current branch left unchanged)')
    g('update-ref', 'refs/heads/save/20270102', commit)
    names = g('diff', '--name-only', head, commit).splitlines()
    hits = []
    for n in names:
        try: b = subprocess.run(['git', '-C', r, 'show', f'{commit}:{n}'], capture_output=True).stdout
        except Exception: continue
        if SECRET.search(b): hits.append(n)
    print(f'{name}: save/20270102 = {commit[:10]} on top of {head[:10]}; {len(names)} files changed in the snapshot; credential-like strings in: {hits[:10] if hits else "none"}')
    os.remove(idx)

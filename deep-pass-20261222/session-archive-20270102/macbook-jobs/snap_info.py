import subprocess, os
repos = ['[home]/Developer/billy', '[home]/Developer/boyd-jeff', '[home]/Developer/job-hunt-system',
         '[home]/Documents/Personal-Job-Backups-Redundant/job-hunt-system-restored/job-hunt-system',
         '[home]/Documents/Personal-Job-Backups-Redundant/job-hunt-system-restored/job-hunt-system/vendor/hiring-without-whiteboards',
         '[home]/Documents/Boyd-source/Boyd-offramp', '[home]/Documents/antigravity/resilient-babbage']
def g(r, *a): return subprocess.run(['git', '-C', r] + list(a), capture_output=True, text=True).stdout.strip()
for r in repos:
    unt = [l[3:] for l in g(r, 'status', '--porcelain', '--untracked-files=all').splitlines() if l.startswith('??')]
    usz = sum(os.path.getsize(os.path.join(r, u)) for u in unt if os.path.isfile(os.path.join(r, u)))
    nomode = len(g(r, '-c', 'core.fileMode=false', 'status', '--porcelain').splitlines())
    stat = g(r, 'diff', '--shortstat'); ws = g(r, '-c', 'core.fileMode=false', 'diff', '--ignore-all-space', '--ignore-cr-at-eol', '--shortstat')
    print(f'{r.replace("[home]", "~")}\n   untracked files {len(unt)} ({usz/1e6:.1f} MB); changes ignoring file modes: {nomode}; diff: {stat or "-"}; ignoring whitespace/CR/modes: {ws or "none"}')

#!/usr/bin/env python3
"""The big step of the proof (step 3) in parts that run side by side or on different machines, one core each.
  python3 part.py kernel_11_100.json K N     pairs K, K+N, K+2N, ... of the 320,400 ; writes part_K_of_N.json and one line to the screen.  Finished parts are skipped.
  python3 part.py kernel_11_100.json join N  are all N parts there, from the same checker and the same kernel, and is no pair open?
Steps 1 and 2:  python3 allpoints.py kernel_11_100.json quick
The same checker (bulk.c) and the same two passes as in allpoints.py: 4 s for each pair, then the pairs left open again with a longer search."""
import sys, os, json, time, hashlib, tempfile, subprocess, shutil
import prepbulk; from allpoints import R1, SB, SL
TOT = 320400; here = os.path.dirname(os.path.abspath(__file__)); fn = os.path.abspath(sys.argv[1]); N = int(sys.argv[3]); tmp = tempfile.mkdtemp(); prepbulk.prep(fn, tmp+'/k.txt', (R1, R1, SB, SL))
key = hashlib.sha256(b''.join(open(f, 'rb').read() for f in (here+'/bulk.c', tmp+'/k.txt'))).hexdigest(); name = lambda k: 'part_%d_of_%d.json' % (k, N); size = lambda k: len(range(k, TOT, N))
if sys.argv[2] == 'join':
    miss = [k for k in range(N) if not os.path.exists(name(k))]; R = [json.load(open(name(k))) for k in range(N) if k not in miss]; same = all(r['key'] == key for r in R)
    good = all(r['pairs'] == size(r['part']) == r['proved']+len(r['open']) for r in R); op = [i for r in R for i in r['open']]; print('parts missing', miss[:20], '| same checker and kernel', same, '| pairs', sum(r['pairs'] for r in R), 'proved', sum(r['proved'] for r in R), 'open', op[:20], 'boxes', sum(r['boxes'] for r in R))
    shutil.rmtree(tmp); done = not miss and same and good and not op and sum(r['proved'] for r in R) == TOT; print('step 3: ALL PAIRS PROVED' if done else 'step 3: NOT COMPLETE'); sys.exit(0 if done else 1)
K = int(sys.argv[2]); assert 0 <= K < N
if os.path.exists(name(K)) and json.load(open(name(K)))['key'] == key and not json.load(open(name(K)))['open']: print('part', K, 'of', N, 'is already done'); sys.exit()
subprocess.check_call(['gcc', '-O3', '-march=native', '-fno-math-errno', '-fno-trapping-math', '-fno-signed-zeros', '-ffinite-math-only', '-fopenmp', '-w', '-o', tmp+'/bulk', here+'/bulk.c', '-lm']); t0 = time.time(); base = dict(os.environ, OMP_NUM_THREADS='1')
def run(where, step, sec, **e):
    b = subprocess.run([tmp+'/bulk', tmp+'/k.txt', where, str(step), str(sec), tmp+'/open.txt', 'x'], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, env=dict(base, **e)).stdout; w = b.split('pairs done')[1].split(); ids = [l.split()[-1] for l in open(tmp+'/open.txt')]
    assert int(b.split('pairs')[1].split()[0]) == (1 if where[0] == '@' else TOT) and int(w[0]) == int(w[2])+int(w[4]) and len(set(ids)) == int(w[4]); return int(w[0]), int(w[2]), ids, int(w[6])
n, p, ids, c = run(str(K), N, 4); assert n == size(K); hard = []
for i in ids:
    open(tmp+'/p.txt', 'w').write(i); m, q, o, d = run('@'+tmp+'/p.txt', 1, 7200, MAXC='20000'); assert m == 1; p += q; c += d; hard.append([int(i), 'open' if o else 'proved', d])
r = dict(key=key, part=K, of=N, pairs=n, proved=p, open=[h[0] for h in hard if h[1] == 'open'], boxes=c, second_pass=hard, seconds=round(time.time()-t0)); open(name(K)+'~', 'w').write(json.dumps(r)); os.replace(name(K)+'~', name(K)); shutil.rmtree(tmp)
print('part', K, 'of', N, ': pairs', n, 'proved', p, 'open', r['open'], 'boxes', c, '| second pass', len(hard), '| %d s' % r['seconds'])

import sys, json
from mclib import synth
N = int(sys.argv[1]); tts = [int(t) for t in sys.argv[2].split(',')]; k = int(sys.argv[3]); out = sys.argv[4]
r = synth(N, tts, k)
if r is None: print('UNSAT', k); json.dump({'k': k, 'result': 'UNSAT'}, open(out, 'w'))
else: print('SAT', k); json.dump({'k': k, 'circuit': r[0], 'outs': r[1]}, open(out, 'w'))

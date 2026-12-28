"""Show what the AI said just before (and after) one of Billy's messages in a Codex session file.
usage: python3 -I bw_context.py <label of the session file> <line of Billy's message> [max_chars=2500]
Prints the previous final answer (A) and the next final answer (A), each cut to max_chars."""
import re, sys
p = '/home/user/obelisk-everything/' + sys.argv[1]; line = int(sys.argv[2]); mx = int(sys.argv[3]) if len(sys.argv) > 3 else 2500
t = open(p, encoding='utf8', errors='replace').read()
ms = list(re.finditer(r'(?m)^(\d+) (\S+) ([A-Z]+) ', t))
def body(i): return t[ms[i].end(): ms[i+1].start() if i + 1 < len(ms) else len(t)].strip()
ln = lambda m: t.count('\n', 0, m.start()) + 1
cur = next((i for i, m in enumerate(ms) if ln(m) >= line), None)
if cur is None: sys.exit('line not found')
prev = next((i for i in range(cur - 1, -1, -1) if ms[i][3] == 'A'), None)
nxt = next((i for i in range(cur + 1, len(ms)) if ms[i][3] == 'A'), None)
cut = lambda s: s if len(s) <= mx else s[:mx // 2] + f'\n[... {len(s) - mx} characters left out ...]\n' + s[-mx // 2:]
if prev is not None: print(f'=== AI ANSWER BEFORE (loc {ms[prev][2]}, line {ln(ms[prev])}):\n' + cut(body(prev)))
print(f'\n=== BILLY (loc {ms[cur][2]}, line {ln(ms[cur])}):\n' + cut(body(cur)))
if nxt is not None: print(f'\n=== AI ANSWER AFTER (loc {ms[nxt][2]}, line {ln(ms[nxt])}):\n' + cut(body(nxt)))

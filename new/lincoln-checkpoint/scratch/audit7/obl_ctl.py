# (1) are the words in one.obl those of words.json / One.lean? (2) controls: change one act, or let y never act -> language must reject
import json,re,subprocess,sys
O='/tmp/claude-0/s/717049487620/scratchpad/obl/rust/target/release/obelisk-lang'
src=open('copy/one.obl').read(); W=json.load(open('copy/words.json'))
lean=open('copy/One.lean').read(); tab=re.findall(r"\(\[([\d, ]*)\], \[([\d, ]*)\]\)",lean); tab=[[[int(x) for x in a.split(',')],[int(x) for x in b.split(',')]] for a,b in tab]
print('Lean table == words.json:',tab==W)
ok=0
for y in range(16):
    for j,(c,w) in enumerate(W):
        e=f'y{y}'
        for L in w: e=f"turn({'abcd'[L] if L<4 else f'y{y}'}, {e})"
        ok+= (f'j{y}_{j} = {e}\n' in src)
print('journeys in one.obl equal to the table:',ok,'of',240)
# wanted products recomputed for y as defined in the file
defs=dict(re.findall(r'^(y\d+|q0) = (.*)$',src,re.M)); print({k:defs[k] for k in sorted(defs)[:17]})
def run(s,n): open(n,'w').write(s); return subprocess.run([O,'run',n],capture_output=True,text=True).returncode
print('original',run(src,'ctl0.obl'))
print('y never acts (y replaced by a as actor inside journeys):',run(re.sub(r'turn\(y\d+, ','turn(a, ',src),'ctl1.obl'))
print('one act changed (y5, journey 4, first c -> b):',run(src.replace('j5_4 = turn(a, turn(c','j5_4 = turn(a, turn(b',1),'ctl2.obl'))

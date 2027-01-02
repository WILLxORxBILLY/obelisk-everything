"""Matched arithmetic and binary witness runs. An extra pair changes no sensor mask."""
from scale_native import clean,integer_check,verify,Path,json,replay
from penalty import witness
from check_order import turn

replay.OUTPUT=Path("penalty-native")
replay.OUTPUT.mkdir(exist_ok=True)
plans={}
# Round 1 knows three independent rows. Round 2 can reuse the first U.
for b,tag,axes in [(2,"Prime",[1,4,8,16,32]),(63,"Dyadic",[1,2,4,8,16])]:
    for n in (5,6):
        # At width five use a basis for the abstract binary sensor.
        sensor=b if n==6 else (b&31)
        for two in ('A','B'):
            first=axes[:2]
            a=axes[2] if n==5 else 32
            c=axes[3]
            z=witness(n,sensor,[(first,a,'B'),(first,c,two)],axes[0])
            assert z['turns']==(44 if n==5 else 46)
            key=tag+str(n)+two
            verify(z)
            if n==6:integer_check(z)
            plans[key]=z
            clean(z,key)
# Two missed tests on seven axes, chosen to miss both stored subspaces.
z=witness(7,1,[([2,4],32,'A'),([2,4],64,'B')],2)
assert z['turns']==48
verify(z)
plans['TwoMisses']=z
clean(z,'TwoMisses')
# Run the same word with exactly the invisible first repair suppressed.
p=z
from field_replay import Program,add
n=7
prog=Program(128)
ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
prog.lines[0]='model Omit {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
def word(bits):return add([x for i,x in enumerate(ports) if bits>>i&1])
inputs=[word(s<<n) for s in range(128)]
states=[s<<n for s in range(128)]
prog.lines.append('case start = ['+','.join(inputs)+']')
for j,block in enumerate(p['blocks']):
    if j==4:continue
    [(u,v)]=block
    prog.lines.extend([f'p{j} = '+word(u),f'q{j} = '+word(u|(v<<n))])
    for i,x in enumerate(inputs):
        out=f's{j}n{i}'
        prog.lines.append(f'{out} = turn(q{j},turn(p{j},{x}))')
        inputs[i]=out
        states[i]=turn(u|(v<<n),turn(u,states[i],n),n)
prog.lines.append('case done = ['+','.join(inputs)+']')
assert sum(t!=i<<n for i,t in enumerate(states))==64
for i,x in enumerate(ports):
    diff=prog.xor(prog.put(f'compare({x},start)',0),prog.put(f'compare({x},done)',0))
    wrong=[((t^(s<<n))>>((i+n)%(2*n)))&1 for s,t in enumerate(states)]
    prog.assert0(prog.xor(diff,prog.read(wrong)))
    if any(wrong):prog.lines.append('refute force('+prog.z+',0,'+diff+',0)')
prog.save('OmitFirst')
replay.stats['OmitFirst']['literal_turns']=46*128
Path('penalty-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
Path('penalty.json').write_text(json.dumps(plans,indent=2)+'\n')

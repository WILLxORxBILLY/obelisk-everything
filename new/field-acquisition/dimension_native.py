"""Reordering one return pair. Frozen native words and omission controls."""
from scale_native import clean,integer_check,verify,Path,json,replay
from dimension import permute,fork,sharp
from check_order import turn

replay.OUTPUT=Path('dimension-native')
replay.OUTPUT.mkdir(exist_ok=True)
plans={}
for b,tag in [(2,'Prime'),(63,'Dyadic')]:
    prefix=None
    for order,name in [([4,3,2,1],'Reverse'),([4,3,1,2],'Exchange')]:
        p=permute(6,b,[1,4,8,16,32],range(1,6),range(1,5),order)
        verify(p)
        integer_check(p)
        assert prefix is None or p['blocks'][:5]==prefix
        prefix=p['blocks'][:5]
        plans[tag+name]=p
        clean(p,tag+name)
        if not p['repair']:continue
        # Suppress exactly the two summit actors, retain all later actors.
        blocks=p['blocks'][:5]+p['blocks'][6:]
        states=[s<<6 for s in range(64)]
        for block in blocks:
            for u,v in block:
                states=[turn(u|(v<<6),turn(u,t,6),6) for t in states]
        failed=[s for s,t in enumerate(states) if t!=s<<6]
        assert len(failed)==32 and all(t%64==0 for t in states)
        p['failure_count']=len(failed)
        p['witness']=failed[0]
        # Same verifier shell, refute equality on exactly the damaged coordinates.
        path=replay.OUTPUT/(tag+name+'.obl')
        lines=path.read_text().splitlines()
        simple=[x for x in lines if x.startswith('model ') or x.startswith(' port') or
                x.startswith(' compare') or x=='}']
        from field_replay import Program,add
        prog=Program(64)
        prog.lines[0]='\n'.join(simple)
        ports=[f'{s}{i}' for s in 'ab' for i in range(6)]
        def word(bits):return add([x for i,x in enumerate(ports) if bits>>i&1])
        inputs=[word(s<<6) for s in range(64)]
        prog.lines.append('case start = ['+','.join(inputs)+']')
        for j,block in enumerate(blocks):
            [(u,v)]=block
            prog.lines.extend([f'p{j} = '+word(u),f'q{j} = '+word(u|(v<<6))])
            for k,x in enumerate(inputs):
                out=f's{j}n{k}'
                prog.lines.append(f'{out} = turn(q{j},turn(p{j},{x}))')
                inputs[k]=out
        prog.lines.append('case endstate = ['+','.join(inputs)+']')
        for i,x in enumerate(ports):
            diff=prog.xor(prog.put(f'compare({x},start)',0),prog.put(f'compare({x},endstate)',0))
            expected=[((t^(s<<6))>>((i+6)%12))&1 for s,t in enumerate(states)]
            prog.assert0(prog.xor(diff,prog.read(expected)))
            if any(expected):prog.lines.append('refute force('+prog.z+',0,'+diff+',0)')
        prog.save(tag+'Omitted')
        replay.stats[tag+'Omitted']['literal_turns']=len(blocks)*2*64
for n in (3,4):
    name='Forced' if n==3 else 'Avoided'
    plans[name]=fork(n,1,2,4)
    verify(plans[name])
    clean(plans[name],name)
for n in (6,7):
    # 1 XOR 4 XOR 7 = 2, so the n=6 case uses the actual prime sensor.
    name='Threshold'+str(n)
    plans[name]=sharp(n,[1,4,7],8)
    verify(plans[name])
    if n==6:integer_check(plans[name])
    clean(plans[name],name)
Path('dimension-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
Path('dimension.json').write_text(json.dumps(plans,indent=2)+'\n')

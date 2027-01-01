"""Countermodels against the actual compiler's output. Controls are never used to issue steps."""
from verify import *
def edit(src,updates):
    for key,rhs in updates.items():
        src,n=re.subn(r'^'+key+r' = [^\n]+',key+' = '+rhs,src,flags=re.M)
        assert n==1,key
    return src
def main():
    p=argparse.ArgumentParser()
    p.add_argument('exe')
    p.add_argument('--write',action='store_true')
    opt=p.parse_args()
    base=Machine('E','ABCDDABC','terminal').run().decode()
    logs=[]
    def test(label,s,bad=(),save=True):
        if save:record('native/'+label+'.obl',s.encode(),opt.write)
        r,rec=trial(opt.exe,s.encode(),label,bad)
        v=r['values']
        logs.append(rec)
        return v
    ref=test('original',base,save=False)
    # Even the entire declared value map is identical. No E contact is needed to fill the slots.
    zero='other(h4,h4)'
    omit=dict(edge12=zero,G12='G11',rail7v12='rail7v11',live5=zero,h5=zero,
              stale5='stale5',raw5='target4',factor5='unit',contact5='out4',tap5=zero)
    omit['stale5']='other(h4,h4)' if not ref['stale5'] else 'h4'
    assert ref['tap5']==0
    sub=dict(edge12='compare([rail3v3],[rail7v11])',G12='turn(p3,p7,G11)',
        rail7v12='turn(rail3v3,rail7v11)',live5='compare([role6i4],[target4])',
        raw5='turn(role6i4,target4)',factor5='enact(unit,read([unit,live6i4],h5))')
    variants={
        'Omit':omit,
        'OtherMiss':sub,
        'Duplicate':dict(G12='turn(p6,p7,turn(p6,p7,G11))',rail7v12='turn(rail6v4,turn(rail6v4,rail7v11))',
                         raw5='turn(role2i3,turn(role2i3,target4))'),
        'EqualProfile':dict(live5='compare([actor4],[target4])',raw5='turn(actor4,target4)'),
        'OldGrade':dict(live5='compare([role2i3],[p7])'),
        'GraphOnlyOmit':dict(G12='G11')}
    for label,v in variants.items():
        got=test(label,edit(base,v))
        assert got==ref,(label,[k for k in got if got[k]!=ref[k]])
        print(label,'same complete native value map',digest(dump(got))[:16])
    # Graph is functional data. The language has no direct readback to enforce this seam.
    br=test('BrokenGraph',edit(base,dict(G9='G8')))
    assert br['G9']!=ref['G9'] and br['packet']==ref['packet'] and all(br[k]==ref[k] for k in br if not k.startswith('G'))
    print('BrokenGraph passes native packet, independent Gram audit rejects at step 9')
    for label,v,bad in [
        ('StaticB',dict(edge9='compare([p2],[p7])'),(0,)),
        ('MissingRepair',dict(fixed='out9'),(0,)),
        ('ForwardSilent',dict(backWord='enact(mobileWord,w6)'),(0,)),
        ('ReversedBirth',dict(witnessWord='enact(live6i4,w7)'),(0,2)),
        ('ForgedSign',dict(observed='other(h4,h4)'),(0,2)),
        ('LatePhase',dict(out9='enact(contact9,minus)'),(2,)),
        ('StaleWitness',dict(refInv='enact(enact(out9,live6i4),"inv")'),(0,2))]:
        got=test(label,edit(base,v),bad)
        print(label,'fails',list(bad),'packet',got['packet'])
    # Flip after link9 has been sealed, before use. Terminal/temporal catch, implicit loses sight.
    for m in MODES:
        src=Machine('E','ABCDDABC',m).run().decode()
        p=src.index('predicted = ')
        altered=src[:p]+'later = enact(out9,minus)\n'+src[p:].replace('out9','later')
        bad=(0,) if m=='implicit' else (2,)
        got=test('Gap_'+m,altered,bad)
        assert (got['observed'],got['fixed']['sign'])==((1,1) if m=='implicit' else (0,0))
        print('After final handoff',m,'observed',got['observed'],'mismatch',got['mismatch'],'residual sign',got['fixed']['sign'])
    # Co-corruption of reference and return can preserve the response. Audit is a stronger observer.
    co=test('JointFlip',edit(base,dict(witnessWord='enact(w7,live6i4,minus)',out9='enact(contact9,minus)')),(0,))
    assert co['observed']==ref['observed'] and co['closeSign'] and co['fixed']['sign']
    same=test('CommonFactor',edit(Machine('E','ABCDDABC','implicit').run().decode(),
              dict(factor1='enact(live6i4,minus)')),(0,))
    assert same['link9']==word(0,0) and same['fixed']['sign'] and not same['mismatch']
    print('Corrupted reference and return, or corrupted common factor, evade relative read. Absolute root check catches both.')
    prefix=base.split('prove covers')[0]
    illegal=prefix+'noProduct = produce(junction,p6)\nnoTurn = turn(p6,junction)\nprove covers([0,0],[1,valid])\n'
    v=test('Silent',illegal)
    assert v['noProduct']['coord']==0 and v['noTurn']==v['junction']
    print('Silent pair yields zero product and unchanged junction')
    for label,expr,msg in [('Cast','turn(junction,p5,compare)','cannot implicitly cast Profile to Port'),
                           ('ReadGraph','compare(G7,p7)','expects Port/Profile')]:
        src=prefix+'unsupported = '+expr+'\nprove covers([0,0],[1,valid])\n'
        record('native/'+label+'.obl',src.encode(),opt.write)
        for text in [src,src.replace('prove covers','refute covers')]:
            with tempfile.TemporaryDirectory() as tmp:
                f=Path(tmp)/'test.obl';f.write_text(text)
                c=sp.run([opt.exe,'run',f],capture_output=True)
                assert c.returncode==2 and msg.encode() in c.stderr
        print(label,c.stderr.decode().strip())
    record('evidence/controls.jsonl',b''.join(dump(v)+b'\n' for v in logs),opt.write)
    print(len(logs),'executable bodies,',sum(len(v['flips']) for v in logs),'independent inversions, two checker rejections in both polarities.')
if __name__=='__main__':main()

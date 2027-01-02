"""All six-prime inputs. Each pair has a common prefix before the return."""
from scale_native import clean,integer_check,verify,Path,json,replay
from temporal import compile_path
replay.OUTPUT=Path("temporal-native")
replay.OUTPUT.mkdir(exist_ok=True)
plans={}
for tag,b,U,Y in [('Prime',2,[1,4,8],[16,32]),('Dyadic',63,[1,2,4],[8,16])]:
    y,z=Y
    for letter,R in [('A',[y,y^z]),('B',[y^z,y])]:
        p=compile_path(b,U,Y,[y],z,R)
        assert p['turns']==54
        verify(p)
        integer_check(p)
        plans[tag+letter]=p
        clean(p,tag+letter)
    assert plans[tag+'A']['blocks'][:-2]==plans[tag+'B']['blocks'][:-2]
Path('temporal-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
Path('temporal.json').write_text(json.dumps(plans,indent=2)+'\n')

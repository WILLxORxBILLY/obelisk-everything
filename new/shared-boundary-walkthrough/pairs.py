"""Generate native checks for the fixed two-turn records, in Star case order."""
from pathlib import Path
root=Path(__file__).resolve().parent

def build():
    text=(root/'Crossings.obl').read_text().split('refute covers(initial,need)')[0].replace('model Crossings','model Pairs')
    states=text.split('case start = [')[1].split(']')[0].split(',')
    actors=states[::2]
    def column(key,ops):
        def apply(value):
            for op in ops:
                value=f'turn({op},{value})'
            return value
        rows=[', '.join(map(apply,states[i:i+4])) for i in range(0,16,4)]
        return '\ncase c'+key+' = [\n  '+',\n  '.join(rows)+'\n]\nread u'+key+' = compare(a,c'+key+')\n'
    text+='\n# Indices 0..7 correspond to '+', '.join(actors)+'.\n'
    text+='# The first origin is o, so joint label zero is (0,0). change = 1 tests (1,1).\n'
    def both(left,right,result):
        return (f'prove force([{left},{right}],0,need,{result})\n'
                f'prove force(change({left},{right}),1,need,{result})\n')
    for i,s in enumerate(actors):
        text+=column(str(i),[s])
        text+=f'refute covers([initial,u{i}],need)\n'
        text+=both("initial",f'u{i}','"free"')
    for i,s in enumerate(actors):
        for j,t in enumerate(actors):
            text+=f'\n# {s} then {t}\n'
            text+=column(str(i)+str(j),[s,t])
            good={s,t} in ({'x','y'},{'z','xyz'})
            text+=('prove' if good else 'refute')+f' covers([initial,u{i},u{i}{j}],need)\n'
            expected='0' if {s,t}=={'x','y'} else '"free"'
            text+=both(f'u{i}',f'u{i}{j}',expected)
    return text

if __name__=='__main__':
    print(build(),end='')

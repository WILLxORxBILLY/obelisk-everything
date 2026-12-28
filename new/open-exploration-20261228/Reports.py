"""Exact test of every coarsening of the maximal six-value report."""
from collections import Counter
from Unique import bank, targets, questions, separates, wins, project


def partitions(prefix=(0,)):
    if len(prefix)==6:
        yield prefix + (prefix[2],)  # G must receive the same value as C
        return
    for v in range(max(prefix)+2):
        yield from partitions(prefix+(v,))


def check():
    # 24 reports all six classes, hence every coarsening. Which other
    # questions allow a particular report? Which allow ALL at fixed arity?
    common=set(questions)-{24}
    count=Counter()
    witness={}
    for size in range(1,7):
        for report in partitions():
            if max(report)+1!=size:
                continue
            req=targets(report)
            def works(q):
                return separates(bank,q,req) and all(
                    wins(project(bank,q,r),{0,q},req) for r in (0,1))
            common={q for q in common if works(q)}
            # A single other working root disproves uniqueness here.
            unique = not common and not any(works(q) for q in questions if q!=24)
            count[size,unique]+=1
            if unique:
                witness.setdefault(size,report)
        print(size, 'values:',count[size,True], 'unique of',
              count[size,True]+count[size,False], 'common roots',
              sorted(common|{24}) if size>1 else len(common)+1)
        if size==2:
            assert common=={8,16,72,256,512,768}
        if size==3:
            assert common=={8,16,256,512,768}
    assert sum(count.values())==203
    assert [count[k,True] for k in range(1,7)]==[0,0,0,14,9,1]
    assert witness[4]==(0,1,2,3,0,0,2)
    print('first minimal report',witness[4])




def signed_control():
    # Cross-check the four-output witness on every root via signed supports.
    from Selection import seven
    from Action import follow, moves, menu, conflicts
    from itertools import combinations
    rows = seven()
    def possible(h, report):
        if len({report[i] for i in h})<=1:
            return True
        if any(report[i]!=report[j] and not conflicts(h[i],h[j])
               for i,j in combinations(h,2)):
            return False
        return any(all(possible(follow(h,q,r),report) for r in (0,1))
                   for q in moves(h))
    target = dict(zip('ABCDEFG','0123002'))
    roots = [q for q in menu if all(possible(follow(rows,q,r),target) for r in (0,1))]
    assert roots==[24]
    h = follow(rows,8,0)
    assert not possible(h,target)
    assert set(h)==set('ABCDFG')
    for report in partitions():
        if len(set(report))<=3:
            assert possible(h,dict(zip('ABCDEFG',report)))
    print('signed check: four-output roots',roots,'after 8/0 all 122 smaller reports pass')


if __name__=='__main__':
    check()
    signed_control()

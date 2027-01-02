"""Reprice a movement program from its actual raw signed responses."""
from replay import *
def price(policy):
    R=[record(policy,i) for i in range(4320)]
    p,w,z=zip(*R)
    assert len(set(p))==4320
    print('distinct transcripts',len(set(p)))
    for kind,vals in [('reads',p),('turns',w)]:
        print(kind,'total',sum(map(len,vals)),sorted(Counter(map(len,vals)).items()))
if __name__=='__main__':price(json.load(open(sys.argv[2])))

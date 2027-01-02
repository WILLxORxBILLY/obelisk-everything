from four import *
def components():
    t=list(match((0,1,2,3)))
    def up(a,b):
        return mp(rel(a,(0,1,4,5))+rel(b,(2,3,6,7)))
    u=perm((1,0,3,2))
    return np.array([[ix(up(a,A),up(b,B),u) for A,B in product(t,repeat=2)]for a,b in product(t,repeat=2)])
def first():
    t=list(match((0,1,2,3)))
    def up(a):return mp(rel(a,(0,1,4,5))+((2,6),(3,7)))
    return np.array([ix(up(a),up(b),perm((1,0,2,3)))for a,b in product(t,repeat=2)])

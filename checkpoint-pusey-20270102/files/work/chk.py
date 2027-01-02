import itertools
b=lambda x,y:int(x!=0 and y!=0 and x!=y)
B=lambda a,c:sum(map(b,a,c))&1
# couple sharing everything: does any own meaning leave all three ties alone?
ties=[(1,1),(2,2),(3,3)]
print('own meanings of a couple that shares all, silent to every tie:',[w for w in [(x,0) for x in(1,2,3)]+[(0,x) for x in(1,2,3)] if not any(B(w,t) for t in ties)])
hub=[(1,2,0),(1,0,3)]
print('hub 1 tied to 2 and 3: own meanings silent to every tie:',[w for w in [(x,0,0) for x in(1,2,3)] if not any(B(w,t) for t in hub)])

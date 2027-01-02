from small import *
P='abcd'
def show(title,n,E,Y,names,q):
    s=Sys(n,E,Y); m,full=s.bfs(); print(title,'|',m,'of',2**len(Y),'one-journey questions, complete search',full,'| states',len(s.seen)); 
    for nm,t in q: print('   ',nm,t,'->',','.join((P[L] if L<n else 'y') for L in s.word(t)) if t in s.Q else 'NEVER')
show('one start item a',1,[],[1],0,[('a',(1,))])
show('two silent items a,c (all 3 non-empty readings)',2,[],[1,2,3],0,[('a and c',(0,0,1)),('a or c',(1,1,1)),('a xor c',(1,1,0))])
show('three silent items',3,[],list(range(1,8)),0,[('a and b and c',tuple(int(y==7) for y in range(1,8)))])
show('one pair, probes = the two items a,b only (F22: probes = items of U)',2,[(0,1)],[2,1],0,[('a and b',(0,0)),('a or b (= 1 here)',(1,1)),('a',(0,1)),('b',(1,0))])
show('one pair, all three things a,b,a+b',2,[(0,1)],[2,1,3],0,[('a and b',(0,0,1))])
show('start a-b and a separate silent c, all readings',3,[(0,1)],list(range(1,8)),0,[('a and b',tuple(int(y&3==3) for y in range(1,8)))])
show('joined start a-b-c inside a two-pair world, all readings',3,[(0,1),(1,2)],list(range(1,8)),0,[('a and b',tuple(int(y&3==3) for y in range(1,8))),('a and c',tuple(int(y&5==5) for y in range(1,8)))])

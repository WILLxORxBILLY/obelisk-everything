import sympy as S
# Classical flagged reset branch: output carries original bit with probability lambda;
# kept branch has output 2 and memory x. No fixed full-output state has common support.
for lam in [S.Rational(1,8),S.Rational(1,2),S.Rational(7,8),S.Integer(1)]:
 arr=[{(x,z):lam/2 for z in range(2)}|{(2,x):1-lam} for x in range(2)]
 assert all(sum(d.values())==1 for d in arr)
 common=sum(min(arr[0].get(z,0),arr[1].get(z,0)) for z in set(arr[0])|set(arr[1]))
 assert common==0
 # Fixed tau I/2: maximum product reset subchannel per input is sum of output minima across memory * 2.
 vals=[sum(2*min(d.get((o,0),0),d.get((o,1),0)) for o in range(3)) for d in arr]
 assert vals==[lam,lam]
 print('relative reset',lam,'full replacer',common)

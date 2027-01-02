exec(open('produce_count.py').read().split("A,Bv,Cv=1,2,4")[0].replace('print(','(lambda *a,**k:None)('))
A,Bv,Cv=1,2,4
def terms(F,x,y,z): return (F(F(x,y),z),F(F(y,z),x),F(F(z,x),y))
def rd(v): return (B(A,v),B(Bv,v))
variants={
 "sum zero":lambda F,t:J(F,*t)==0,
 "three terms equal":lambda F,t:len(set(terms(F,*t)))==1,
 "readers A,B see equal bits on the three terms":lambda F,t:len({rd(v) for v in terms(F,*t)})==1,
 "readers A,B see the sum silent":lambda F,t:rd(J(F,*t))==(0,0),
 "readers A,B,C see the sum silent":lambda F,t:rd(J(F,*t))==(0,0) and B(Cv,J(F,*t))==0,
}
for name,test in variants.items():
    s1=[P for P in prod if test(rules[P],(A,A,Bv))]; s2=[P for P in s1 if test(rules[P],(A,A,Cv))]
    print(f"{name}: 56 -> {len(s1)} -> {len(s2)}")

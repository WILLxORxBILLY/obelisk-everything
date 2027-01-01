from sweeps import *
def advance(a,w,bit8):
    G=gm(4)
    v=a+256*bit8
    for i in w:v^=p(v&G[int(i)])<<int(i)
    return v&255
def test(word,x,y=0):
    X=[0]*8
    for j in map(int,word):
        X[j]^=(1<<j)^reduce(xor,[X[i] for i in bits(H[j])])
    assert X==[ ((x>>i&1)*((x if not y or Q(y) else 0)^y))^((y>>i&1)*x) for i in range(8)]
for b,rows,values in [
    (0,['37','137','4137','2137'],[111,231,109,247,121,227,109,247]),
    (1,['7','213127','4213127','5213127'],[96,224,110,240,94,192,110,240])]:
    for j,(a,c) in enumerate(zip(values,values[1:])):
        k=rows[j if j<2 else 2+j%2]
        assert advance(a,k,1-j%2)==c and c>>7==1-j%2
        if b:assert advance(3,k,0)==3
test('0213521462137312641253120',247)
test('352146213731264125301352146213731264125310',3,240)
test('01401231413210421312',3,12)
print('Both heads, wraparound, fixed vector and all terminal tensors passed')

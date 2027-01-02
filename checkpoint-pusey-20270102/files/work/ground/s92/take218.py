c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c
    assert c.count(a)==1,(c.count(a),a[:100]); c=c.replace(a,b)
rep("    - *Whole numbers.* By odd and even nothing can run away, but plus and minus are one, and so nothing cancels as it does in a wave (step 174). With halves the act of run 43 does it, and the halves are supplied.","    - *Whole numbers.* The register has a cancelling of its own: by odd and even, two alike make nothing. With it nothing can run away. But it gives no round front. On a square net, from 1 at one place, 769 places are odd after 101 beats. They reach the corners of what can be touched at all, and 228 of them lie beyond the round edge. [computed, same scan; the framework session's review] That is the pattern of copies with gaps of step 174. So it is not enough that amounts cancel. A round wave needs signs and sizes, and these are supplied. With halves the act of run 43 does it, and the halves are supplied too.")
rep("So the wave is in the mean, and in no single run.","So the wave is in the mean, and in no single run. The register has one run and no mean over runs, unless something adds up over runs. And where all that is ready goes at once, all directions go at once: that is g = 1 on the whole net, which runs away. (The framework session's review.)")
rep("  - *So one direction stands out twice.* On a row the order alone gives the cone of light, and two kinds of links are enough for it (steps 206 and 214). And on a row the turn makes a wave with nothing tuned. For both, something must be supplied in more directions.","  - *One fact, two consequences: a place in a row has two neighbours.* So the order alone gives the cone of light there (steps 206 and 214). And so the turn makes a wave there with nothing tuned. In more directions something must be supplied for each of the two. (That it is one fact: the framework session's review.)")
i=c.index("  - *Known before.* The list of nets with no s beyond 2 is known."); j=c.index(" New here is what it says of the register's turn",i)
c=c[:i]+"""  - *Known before.* The list of nets with no s beyond 2 is a theorem of J. H. Smith ("Some properties of the spectrum of a graph", 1970): they are the Dynkin diagrams with single links and their extended ones. (The paper exists as named, checked against OpenAlex; not read here. What it says is taken from a search excerpt of later papers and from the framework session.) So the count up to 11 places is a check of a known theorem. That the turns with signs come back just on the first of them is known too, from memory. So is the law of a wave with a mass on a net."""+c[j:]
rep("For long waves that is how a mass stands in the law of a wave.","For long waves that is how a mass stands in the law of a wave: ω² is about (2 − g n) + g × the square of how fast the wave turns along the net.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
a="all connected nets of up to 11 places with no s beyond 2, computed\t"; assert t.count(a)==1; t=t.replace(a,"all connected nets of up to 11 places with no s beyond 2, computed, a check of J. H. Smith's theorem\t"); open('STATUS.tsv','w',encoding='utf8').write(t)
p='checks/WhereTheTurnWavesScan.py'; s=open(p,encoding='utf8').read().rstrip('\n')+'''
print('7. the turn by odd and even on a square net, 0 and then 1 at one place: how many places are odd, how many of them beyond the round edge, the farthest in links')
for T in (51,101,201):
    n=2*T+5; m=T+2; a=np.zeros((n,n),np.uint8); b=a.copy(); b[m,m]=1
    for t in range(1,T): s=np.zeros_like(b); s[1:]^=b[:-1]; s[:-1]^=b[1:]; s[:,1:]^=b[:,:-1]; s[:,:-1]^=b[:,1:]; a,b=b,s^a
    y,x=np.nonzero(b); x=x-m; y=y-m; print('  beat %d: %d, %d, %d'%(T,len(x),(2*(x*x+y*y)>(T-1)**2).sum(),(abs(x)+abs(y)).max()))
'''
a="1. All connected nets of up to 11 places on which no wave has a neighbour sum of more than 2 times itself. Complete:"; assert s.count(a)==1
s=s.replace(a,"1. All connected nets of up to 11 places on which no wave has a neighbour sum of more than 2 times itself (J. H. Smith's theorem, 1970, checked). Complete:")
open(p,'w',encoding='utf8').write(s)

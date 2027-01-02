# Things kept apart (a thing = its number). All ready ones go at each beat, both orders, each once.
# Question: what do "done" and the whole show about which things were made, and by whom?
import itertools
def B(a,b): return a!=0 and b!=0 and a!=b
def run(start,beats):
    mean=list(start); made=[None]*len(start); born=[0]*len(start); done=set(); hist=[]
    for t in range(beats+1):
        hist.append((len(mean),set(done)))
        if t==beats: break
        n=len(mean)
        for a in range(n):
            for b in range(n):
                if B(mean[a],mean[b]) and (a,b) not in done:
                    done.add((a,b)); mean.append(mean[a]^mean[b]); made.append((a,b)); born.append(t+1)
    return mean,made,born,done,hist
mean,made,born,done,hist=run([1,2],3)
for t,(n,d) in enumerate(hist):
    # nothing done yet with anything = newest?
    idle=[i for i in range(n) if all((i,j) not in d and (j,i) not in d for j in range(n))]
    newest=[i for i in range(n) if born[i]==t]
    pairs={}
    for i in newest:
        if made[i]:
            fits=[(a,b) for (a,b) in d if mean[a]^mean[b]==mean[i]]
            pairs.setdefault(len(fits),0); pairs[len(fits)]+=1
    print('beat',t,'things',n,'| nothing done with it = newest:',idle==newest if t else 'n/a','| done pairs that fit a newest thing (how many: things):',pairs)
# the whole, all starts of up to 4 things on one pair, both kinds needed: if a reader takes "not other to the whole" as "was made", how often is it right?
right=wrong=silent=0; ex=None
for k in range(2,5):
    for st in itertools.combinations_with_replacement([1,2,3],k):
        if len(set(st))<2: continue
        w=0
        for s in st: w^=s
        if w==0: silent+=1; continue
        ok=(w not in st)
        if ok: right+=1
        else:
            wrong+=1; ex=ex or st
print('starts of 2 to 4 things with two kinds or more: right',right,'wrong',wrong,'whole silent',silent,'first wrong',ex)

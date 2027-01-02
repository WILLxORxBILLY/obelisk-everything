# Can the present state answer "did it fire?" Same actor a, known start x (other to a), n firings.
import numpy as np
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);U=(np.eye(2)+1j*X)/2**.5
g=Z.copy();word=[]
for n in range(8): word.append(tuple(np.round(g.flatten(),6))); g=U@g@U.conj().T
lab=[n%2 for n in range(8)]
cls=lambda s:[s.index(v) for v in s]
print('labels only, firings told apart mod',len(set(lab)),cls(lab)); print('signed words, told apart mod',len(set(word)),cls(word))

# Exact label-only line-tree counts and history-fibre coding

[Origin 23](https://github.com/WILLxORxBILLY/obelisk-everything/commit/178d65827210d60fc7b802af8938880bd38f8bf4) and [Blueprint 09](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0504bc0f59790fc3d7e4403e6638b57cae6dacb7). Dictionary enforces unequal ends and matching middle label. All claims below are for the explicit label-only model, not full native coordinates, occurrence metadata or cross-sibling restrictions.

## Proven word count
A path of nonidentical adjacent labels with exposed ends p != r admits at least one valid binary tree iff it has length one or uses at least three distinct labels. Proof by induction: take the first label q not in {p,r}. Left subpath to q is either one edge or contains all p,r,q. If right subpath is one edge or contains a third label besides q,r, both can be bracketed by induction. Otherwise it alternates q,r, with length at least three; choose its last q as root junction instead, making the right subpath one edge and left contain p,q,r. Conversely, a composite with only p,r cannot have a distinct root junction. For fixed unequal endpoints number of legal leaf words at n is ((m-1)^n-(-1)^n)/m minus 1 if n is odd and >=3, else minus 0, by off-diagonal entries of (J-I)^n.

## Exact enumeration and exact tree-fibre DP
Enumerated all candidate vertex sequences with endpoints 0,1 for four ports and lengths 1–10. For a given vertex sequence w, set D[i,i+1]=1 for adjacent unequal pair; D[i,j]=0 if endpoints equal; otherwise D[i,j]=sum over i<k<j of D[i,k]*D[k,j]. Summed counts equal Catalan(n−1)*2^(n−1) at all n, legal leaf-word counts agree with proof. For each given legal word the same table provides root-cut block ranking and exact unranking, without enumerating trees. Results (n, candidate leaf words, legal words, trees, maximum word's tree fibre, example attaining max, required worst-case supplementary bits):
1 | 1 | 1 | 1 | 1 | 01 | 0
2 | 2 | 2 | 2 | 1 | 021 | 0
3 | 7 | 6 | 8 | 2 | 0231 | 1
4 | 20 | 20 | 40 | 3 | 01231 | 2
5 | 61 | 60 | 224 | 6 | 012321 | 3
6 | 182 | 182 | 1344 | 12 | 0120321 | 4
7 | 547 | 546 | 8448 | 36 | 02132031 | 6
8 | 1640 | 1640 | 54912 | 79 | 021301231 | 7
9 | 4921 | 4920 | 366080 | 188 | 0213012031 | 8
10 | 14762 | 14762 | 2489344 | 443 | 02103201231 | 9

Through ten leaves, fixed ends: 22,139 leaf words (15 fixed bits); 2,920,403 actual ordered trees including leaf labels (22 fixed bits). If outer endpoints travel with the state: 265,668 words (19 bits), 35,044,836 trees (26 bits). If the leaf word is already supplied, up to 443 lawful bracketings are possible and exactly 9 additional fixed bits are necessary and sufficient, attained by vertex word 0,2,1,0,3,2,0,1,2,3,1. Sequential 15-bit word and separate 9-bit supplementary shape fields cost 24 vs optimal 22 joint bits. No free length for joint code. Distinct from conditional rank-six 69-bit target.

Uniform distribution over all fixed-end lawful trees through ten leaves (explicit distribution, not physically forced): H(tree,word)=log2(2920403)=21.47773603636925 bits; H(tree|word)=7.431668773351318 bits; H(word)=14.046067263017932 bits; at exactly ten leaves H(tree|word)=7.637590871515065. Entropy is not worst-case fixed record width, no claim of geometric entropy-locus equality. This is a common operational partition for entropy, Observer closure and Blueprint compiler. Price operand access and scratch, distinguish possessing the word from callable split. 
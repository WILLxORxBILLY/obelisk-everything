c=open('CHAIN.md',encoding='utf8').read()
a="In a world with three directions of places some kinds are strangers: two links in the same half of a turn but one have no fact in common."
assert c.count(a)==1
c=c.replace(a,"In a world with three directions of places some kinds are strangers: two moments of a turn that are an even number apart, as forth in 1 and forth in 3, have no fact in common.")
open('CHAIN.md','w',encoding='utf8').write(c)

c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c
    assert c.count(a)==1,(c.count(a),a[:100]); c=c.replace(a,b)
rep("In more directions it runs away. The act of run 43, which does not, is the row's turn in the mean over the directions, and that mean is supplied.**","In more directions it runs away. The reason is wider than the turn: a wave that goes out all round must get thinner, and a whole amount can not. The act of run 43, which has halves, is the row's turn in the mean over the directions, and that mean is supplied.**")
rep("  - *Least repair: one number, g.* Nothing runs away only if g is not more than 2/n.","""  - *Forced, for every rule: a whole amount can not thin out.* Let the amounts be whole, and let the sum of their squares never pass C. Then at every beat at most C places have something (`few_places`). So nothing can be in more than C directions at once (`not_all_round`). No rule is assumed here, linear or not. On a row nothing has to get thin: what goes out goes to two sides. In more directions a wave that goes out all round has ever more places to fill. [Lean, same file] The act of run 43 does get thinner. From 1 at one place of a square net the greatest amount after 50, 100, 200 and 400 beats is 0.057, 0.040, 0.028 and 0.020, as 1/√t, and the sum of the squares over two beats stays 1. [computed, same scan]
    - *For linear rules more is known.* The Ellis session, in its review: take any linear rule that is alike in every place, with finitely many values at each place, whole weights and finite reach, whose waves neither grow nor die. Then its waves go straight on in finitely many directions, and no front is round, also where the sum of the squares grows slowly. That rests on Kronecker's theorem for several variables (W. Lawton 1977, D. Boyd 1981, C. Smyth 1981). [as told by the Ellis session, from memory of the papers; not read here] Its program tried 51⁴ rules with two values at each place of a square net: 11,712 have waves that neither grow nor die, by a test at nine waves, and all of these go straight. [the program: the Ellis session; rerun by the framework session, not here]
    - *So what is missing in more directions is not the minus. It is the fraction:* an amount that can be shared out among more than two.
    - *What is left open by this.* A large start: from an amount A at one place up to A² places can have something, so it can thin out for a while. Something at every place: then the sum of the squares has no bound, and a wave can be a change in how much there is over a region. That is known from gases on a net (step 170). And the register's turn is not linear in the two that meet, x + B(x, y) y. (The last: the Ellis session.)
  - *Least repair: one number, g.* Nothing runs away only if g is not more than 2/n.""")
rep("So it is not enough that amounts cancel. A round wave needs signs and sizes, and these are supplied. With halves the act of run 43 does it, and the halves are supplied too.","So it is not enough that amounts cancel. A round wave needs signs, sizes and fractions, and these are supplied.")
rep("More directions ask for a number that is not whole, or for a mean over many runs. With that number, news goes out in a cone that is round exactly, though the order stays as it was.","In more directions a round wave needs amounts that can be shared out, and whole amounts can not. With the fraction 1/k news goes out in a cone that is round exactly, though the order stays as it was.")
rep("the speed of waves is the Maldacena session's, here for every g.","the speed of waves is the Maldacena session's, here for every g; that no linear whole rule has a round front is the Ellis session's.")
rep("In more directions it has the minus too, but in whole numbers it runs away (step 218).","In more directions it has the minus too, but in whole numbers it runs away, and no whole amount can thin out as a round wave must (step 218).")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
def rt(a,b):
    global t
    assert t.count(a)==1,a; t=t.replace(a,b)
rt("on straight steps in k directions no wave of it is faster than 1/root k in any direction\t","on straight steps in k directions no wave of it is faster than 1/root k in any direction; whole amounts whose squares add up to C at most are in C places at most, by any rule, so they can not go out alike in all directions\t")
rt("no_wave_faster, packet_speed, slant)","no_wave_faster, packet_speed, slant, few_places, not_all_round)")
open('STATUS.tsv','w',encoding='utf8').write(t)
p='checks/WhereTheTurnWavesScan.py'; s=open(p,encoding='utf8').read().rstrip('\n')+'''
print('8. run 43 on a square net from 1 at one place, standing: the greatest amount, and the sum of the squares over two beats')
for T in (50,100,200,400):
    L=int(T*.72)+60; a=np.zeros((2*L+1,)*2); a[L,L]=1; b=.25*near(a)
    for t in range(1,T): a,b=b,.5*near(b)-a
    print('  beat %d: %.4f, %.3f'%(T,max(np.abs(a).max(),np.abs(b).max()),(a*a).sum()+(b*b).sum()))
'''
open(p,'w',encoding='utf8').write(s)

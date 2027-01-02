sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/- That it fits the Pusey session's net\. There six links meet at a point, and here three\. Both have cells of eight \(here in the cube that repeats, from the books\)\. I do not know if that means anything\.\n/- That it is good for things that *go*. **It is not.** See section 5a.\n/, 1);
  must(s/## 6\. What is read into it\n/## 5a. Two nets, one cube

*Added the same day.* I had asked the Pusey session whether its small cube can sit in this net. Its answer (step 598, checked again by the framework session) is **yes and no**.

- **The same cube.** Take the least pattern and undo just its odd rings. What is left is a cube: the four kinds, each taken twice, and the two copies of a kind sit at opposite corners. It is the small cube in which the Pusey session found step, mass, charge and hand.
- **Both nets are this cube, unrolled.** In mine the three ties of a record go along the three edges of the cube, one each. In the Pusey session's there are six, two along each edge, one forth and one back. My rule that two facts at the same two kinds are one leaves three in the place of six.
- **But things that go need the other net.** Here the slow waves of such things fill whole surfaces, and have no one speed. There they are single points, and have one. So light and electrons are at home there and not here. What runs round here (section 5) is a wave of agreement, without the signs.

The Pusey session sees three ways out: two facts may join the same two kinds if forth and back tell them apart; or things go by another round; **or things live on the one net and records on the other, and the small cube is where they meet.** The last is its guess. Nobody has shown any of them.

## 6. What is read into it
/, 2);
  must(s/- \*\*The Lincoln session:\*\* rings last\. \*\*The Pusey session:\*\* far is when;/- **The Lincoln session:** rings last. **The Pusey session:** all of section 5a; far is when;/, 3);
  must(s/- \*\*The hand\.\*\* Left or right: who picks it\?/- **The two nets.** Do things live on the one and records on the other, and does the small cube join them?\n- **The hand.** Left or right: who picks it?/, 4);
  must(s/- \*\*Known:\*\* the net \(F\. Laves; H\. S\. M\. Coxeter, 1955; T\. Sunada, 2008\)\./- **Known:** the net (F. Laves; H. S. M. Coxeter, 1955; T. Sunada, 2008). Things that go on it: M. Hermanns and S. Trebst, Phys. Rev. B 89, 235102 (2014), named by the Pusey session./, 5);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Added the same day:\*\* "no strangers")/- **Two nets, one cube** (Pusey session, step 598): undo just the odd rings of the least pattern and a cube is left, and this net and that of step 490 are both this cube unrolled. But things that go have one speed only on the net of 490. Three ways out are named there, none shown.\n$1/, 6);
} else {
  must(s/(which gives as many rings as a record has sides just for three; and that a ring closes only if it must\.)/$1 This net and the Pusey session's are the same small cube, unrolled in two ways. Things that go have one speed only on the other one (step 598), so perhaps things live on that and records on this./, 7);
  must(s/\*\*The questions to force now are: why no strangers, who picks the hand, and how do new records come in\?\*\*/**The questions to force now are: do things and records live on two nets that meet in one cube, why no strangers, who picks the hand, and how do new records come in?**/, 8);
}

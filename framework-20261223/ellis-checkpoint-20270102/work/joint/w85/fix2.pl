if ($ARGV =~ /README/) {
  s/(\| Why did our pasts have none\? \|)/| What is "far"? | **The least number of acts that join the two, and one more** [Lean: `far`, and by hand] |\n$1/ or die 1;
  s/## 3\. Place and bend in one past/### What is far?

The framework session passed this on while the run was under way: with "joined by an act" for "next to", a past of two linked pairs has places, but nothing in it is far. Is distance a number of cuts, or a number of joining acts?

**Of joining acts.** Let a thing join the points a and c, made by any acts in any order. Then there is a way from a to c of just as many start links as it has start things behind it. [Lean: `far`] So no fewer acts than the distance less one can join the two. And so many are enough: join the links of a shortest way one after the other. [Mine] So far is the least number of joining acts, and one more. With room it has no bound. With four free start things there are 15 meanings in all, so nothing can be far.

**Not of cuts.** How many cuts ago two places parted is a tree again, and has no row in it (section 1). Two places next to each other can have parted at the first cut, if an old place stands between their links. [Mine]

## 3. Place and bend in one past/ or die 2;
} else {
  s/(- \*\*With room, place and bend are both there in one past\.\*\*)/- **Far is the least number of joining acts, and one more** (asked by the framework session). A thing that joins two points has a way of start links between them, as long as the number of start things behind it (`far`; that so many are enough is by hand). The number of cuts since two places parted is not a distance: it is a tree.\n$1/ or die 3;
}

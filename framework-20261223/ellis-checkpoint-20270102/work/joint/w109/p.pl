sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/\*\*The Finster session reads the net in another way: it is no history, but one moment\.\*\* I had taken that as a way out\. Now I leave it open, since the same net has both readings\.\n.*?(?=## 6\. What is read into it\n)/**Can the net be one moment instead, and all three directions of space?** The Finster session had argued so: all its facts are silent to each other, and a fact before and after a writing are other. I had taken that as a way out. **It has withdrawn the argument since.** Only a fact and the same fact *written over* are other. [Lean: `one_moment`] A fact that is *kept* is silent to what is written later, and both can be sure together. So "all facts are silent" says that nothing in the net was written over. It does not say that all is at one time. The net has both readings, and can not tell them apart.

**What decides is this: are facts kept, or written over?** (Finster session)
- *Kept.* Each record is written once. Then the net is a history that grows, with two directions of places and one of time.
- *Written over.* Records are written again on the same facts. Then the net stays, all three may be of space, and time is a count beside it. To be shown: that the facts which stand at one moment have this pattern.

By run 103 a world holds only if what is written is kept, and by run 104 it then needs new room without end. **So my own earlier runs speak for the first reading.** With finite room facts must be written over, and then the second is possible.

/s, 1);
  must(s/3\. \*\*That all facts of the net are sure at once\*\* \(section 5b\)\. And that a fact/3. **That all facts of the net are silent to each other,** also those of records far apart. Within one record that is run 94. For the whole net I put it in, and no proof here covers it, as the framework session has pointed out. And that a fact/, 2);
  must(s/- \*\*The Finster session:\*\* that the net is one moment and not a history; no strangers,/- **The Finster session:** the question whether facts are kept or written over (5b), and the withdrawal of its "one moment"; no strangers,/, 3);
  must(s/"So "every pair or none" picks/"So "every pair or none" picks/ || 1, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/The Finster session reads the net as one moment, and that is left open: the net is what is sure at once, a fact before and after a writing are other \(`one_moment`\), and time is the row of writings\. It rests on all facts of the net being silent to each other, and that is put in\./The Finster session had argued that the net is one moment, and has withdrawn it: only a fact and the same fact written over are other (`one_moment`), and a kept fact is silent to later ones. So it hangs on this: are facts kept (a history that grows, two of places and one of time) or written over (all three may be of space)? Runs 103 and 104 speak for kept./, 10);
} else {
  must(s/The Finster session reads the net as one moment, and that is open\./What decides is whether facts are kept (then it is two and one) or written over (then all three may be of space), and runs 103 and 104 speak for kept (Finster session's question)./, 20);
  must(s/and that all facts of the net are sure at once\./and that all facts of the net are silent to each other./, 21);
}

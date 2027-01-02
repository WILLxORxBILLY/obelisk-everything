# the replay of run 92 from that of run 91; notes in run 91; short list; all by name of the file
if ($ARGV =~ /replay/) {
  s/Replay of run 91/Replay of run 92/; s/orders/alike/g; s/first_obl/who_obl/g; s/G18/G19/g; s/PLATE-22-first/PLATE-23-who/g; s/First\.lean/Who.lean/g; s/First\.log/Who.log/g; s/kind\.mjs //g; s/every way of reading/doubles, drawn by chance/ or die 1;
} elsif ($ARGV =~ /first/) {
  s/(## The answer\n\n)/$1> **Run 92 (`..\/who\/README.md`) corrects a word.** Nothing here is read for how it was made: nobody can do that. What comes in is a *double*, a thing that looks like a made one to those who know no more than the pair, together with a start thing that can tell the two apart. Counts and proofs stand. But the trade in section 6 is off: the readers are start things.\n\n/ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Next:\*\* who reads\?)/- **Corrected by run 92:** not "read for how they were made". Doubles come in, each with a start thing that can tell it.\n$1/ or die 3;
} else {
  s/thirty-second to ninety-first runs/thirty-second to ninety-second runs/ or die 4;
  s/\*\*The question to force now is: who reads\?\*\*/**Nobody reads how a thing was made (92, `closure\/who\/README.md`).** What looked like a reading is a meeting. To a past that knows only some of the start, a thing from outside can look just like one of its own. Only one that knows a start thing which that past does not know can tell. In a world of links there are no such doubles, in ours there are. So "something reads" is off the list. A start with room that branches gives it, and where the branch comes from stays open. **The question to force now is: who sees plus or minus?**/ or die 5;
  s/(\| \| \| 91 \| `closure\/first\/README\.md` \|\n)/$1| | | 92 | `closure\/who\/README.md` |\n/ or die 6;
}

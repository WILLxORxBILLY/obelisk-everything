my $why = "In a start of links between points, let the two ends of a link be the things {a, b} and {b, c}. What is other to both shares just one point with each. So it has the point b in it, or it is {a, c}. [Mine; the Pusey session reports a proof in Lean, step 350, which I have not seen] So a ring round that link stands at the point b. **There a bend belongs to points, and not to links as in the cut nets.**";
if ($ARGV =~ /grain\/README/) {
  s/(\*\*The other kind of start\*\* \(one start thing for each place\))/**A limit that I had not said.** $why So "one link" above is the distance of two points, and "edge and face" are two such distances. Neither is yet a link of the cut nets with its ring of four or six. For that one needs the other kind of start.\n\n$1/ or die 1;
  s/- That a bend on single links comes out as the law of lengths asks\./- That a bend on single links comes out as the law of lengths asks. In this start it even belongs to points (section 4)./ or die 2;
  s/That is the question to force now\.\n/That is the question to force now, and on the other kind of start: one start thing for each place. It has room, and its rings go round links.\n/ or die 3;
} elsif ($ARGV =~ /place\/README/) {
  s/(- Other starts than these two: links between points, and places next to each other\. Both are plain grids\.)/- A bend at links in the start of section 3. $why The start of places has rings round links. There I have counted the pieces (section 4), but not the bends.\n$1/ or die 4;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Not shown:\*\* the start of places beyond depth 3 \(there small meanings)/- **Limit** (step 350, reported by the Pusey session; the argument checked by hand): in the start of links between points a ring round a link with the ends {a, b} and {b, c} stands at the point b. So there a bend belongs to points, and not to links as in the cut nets. The start of places has rings round links, and room.\n$1/ or die 5;
}

if ($ARGV =~ /README/) {
  s/For the order of acts it is still open \|/For the order of acts there is nothing to keep apart: all of it is kept (step 438) |/ or die 1;
  s/(\| \*\*The least start that has one holds six things:\*\*)/| **In a world of links nothing can even be written down.** What agrees with a thing afterwards, agreed with it before | [Lean: `nothing_is_written`, added the same day] |\n$1/ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/- \*\*Next:\*\* do all who share also agree on what happened\?/- **Next:** where do odds other than none, half and all come from? (That all who share agree on what happened is settled by step 438: all of it is made and kept.)/ or die 3;
  s/; whether all who share agree on what happened \(step 406\)\././ or die 4;
} else {
  s/A world of links has none\. The least start with one/A world of links has none, and nothing can be written down there at all. The least start with a record/ or die 5;
  s/\*\*The question to force now is: do all who share also agree on what happened\?\*\*/**The question to force now is: where do odds other than half and half come from?**/ or die 6;
}

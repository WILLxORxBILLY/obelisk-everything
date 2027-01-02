# notes in run 90 and run 89
if ($ARGV =~ /start/) {
  s/(\*\*What makes the first pair silent\?\*\*[^\n]*\n)/$1\n**Run 91 (`..\/first\/README.md`): nothing has to, silence comes by itself.** What does not come by itself is to read how a thing was made. One pair can bear one reading and stay a world of links. A second one always makes a branch.\n/ or die 1;
  s/That the law of lengths is made of lengths only in four \(10 = 10\) marks four, but may not force it\./That the law of lengths is made of lengths only in four (10 = 10) marks four. It does not force it: by Pusey's step 378 strong news leaves one law in five directions too, seen from afar. [Reported to me, not published, not checked]/ or die 2;
} else {
  s/Then five would be as good as four here\. \[Mine, not tried\]/Then five would be as good as four here. **That is so, by Pusey's step 378:** seen from afar one law is left in five directions too. [Reported to me, not published, not checked] So 10 = 10 marks four, and does not force it./ or die 3;
}

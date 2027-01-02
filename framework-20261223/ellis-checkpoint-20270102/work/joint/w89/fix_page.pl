if ($ARGV =~ /atlas/) {
  s/for\(const D of\[2,5,6,4,3\]\)/for(const D of[2,5,4,3])/ or die 1;
  s/The picture shows two of the directions only, so lines may cross in the picture and not meet\./The picture shows two of the directions only. So lines may cross in it and not meet, and common places may lie on top of each other./ or die 2;
} else { s/c1 === 28 && await p\.locator\('#c \.d'\)\.count\(\) === 26/c1 === 23 \&\& await p.locator('#c .d').count() === 21/ or die 3; }

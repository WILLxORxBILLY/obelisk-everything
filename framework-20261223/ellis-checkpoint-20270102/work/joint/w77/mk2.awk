# moves the numbering of places up, and states that the short list is the net in numbers
/^def star \(b/{star=1}
/^\/-- \*\*2\. It is the same net/{print "STARIS"; skip=1; next}
skip&&/^theorem star_is/{skip=0; next}
/^\/-- a whole number for each place near the old link/{c=2; next}
c>0{c--; next}
{print}

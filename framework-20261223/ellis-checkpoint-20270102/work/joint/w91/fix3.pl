if ($ARGV =~ /orders/) {
  s/(say\('both orders are read, each by its own reader', both\);\n)/say('two readers, and both read the same one of the two', B.flatMap(e => wide((a, b) => wide((c, d) => net(6, [[X, Y, 1], [X, T, 1], [Y, T, 1], [X, S, 1], [Y, S, 1], [W, X, a], [W, Y, b], [W, T, a ^ b ^ 1], [W, S, a ^ b], [V, X, c], [V, Y, d], [V, T, c ^ d ^ 1], [V, S, c ^ d], [W, V, e]]))).flat()));\n$1/ or die 1;
} elsif ($ARGV =~ /atlas/) {
  s/R=w<500\?104:170/R=w<500?84:170/ or die 2;
  s/\$\{g\[5\]\}, \$\{t\}<\/text>/\${g[5]}, \${w<500?t.replace(' thing','').replace(' things','').replace('nobody reads','no reading'):t}<\/text>/ or die 3;
} else {
  s/My first list of 32 ways had 24 that were no readings at all: their reader answered by the meaning\. They gave links, and that is how I saw it\./My first list of 32 ways gave links in 16. I looked: there both readers read one and the same thing, and the other went by its meaning./ or die 4;
  s/(\*\*I tried every way\.\*\*)/**Two readers of one thing are one reading.** If W and V both read [x, y], and nobody reads [y, x], the world stays made of links: 32 ways of 32. [Program] What counts is how many made things are read, and not how many read them.\n\n$1/ or die 5;
  s/\(run 90\)\. That it began with one pair is step 60\./(run 90). That the register begins with one pair is step 60./ or die 6;
}

# Sharing the diagonal products across classes

[Four-turn decomposition and original compiler](../bank24/FOUR.md) · [Two-call route](../bank24/FUTURES.md) · [Report 25](REPORT.md)

## 1. A sufficient code, with an exact converse for this construction

Work in a row basis of the measured matrix H. Its distinct nonzero binary columns h have multiplicities $k_h$. Let r be the rank, m the number of sites, B the four-turn dimension including the unit and $L=B-1-4m$. Keep all the hypotheses of Report 24. In particular, independently chosen continuations are allowed, the terminal is present and all products at a common future are required.

Choose n binary labels $u_j$ of length r. For each h independently require $k_h$ **pairwise disjoint** subsets of positions, each with label XOR equal to h. Overlaps between different classes are allowed. This is the disjoint recovery condition used in binary linear private information retrieval codes, with arbitrary targets and possibly different demands. It places no privacy assumption on the language.

Assign one subset to each site. At gate j let J contain all sites using position j. At most one comes from each class. After forming the pure tensors in the four-turn decomposition, the diagonal
$$D(J)=\sum_{i\in J}a_i d_i=
    \left(\sum_{i\in J}a_i\right)\left(\sum_{i\in J}d_i\right)
    +\sum_{i\ne l\in J}a_i d_l$$
costs at most one product. Every correction is available because distinct nonparallel columns form an independent pair. Take the vector sum $\sum_j u_j D(J_j)$ and add the local contrast corrections to get Hq. Complete the quotient products as in Report 24. The bill is **at most $L+n-r$**, since these n products occupy the place of r baseline directions. Unused labels can be discarded.

Conversely in a stage consisting only of these diagonals followed by free corrections from the pure contrast tensors, collect the r coefficients of each gate as its label. Comparing the local missing direction at a site forces the label XOR over its positions to be h. The comparison is legitimate because that direction lies outside the unit and local contrast space. The J rule gives disjointness. Thus minimizing n is exact for this diagonal stage. A general straight-line program may use products of earlier paid outputs in other ways. The code lower bounds below are confined to this construction.

## 2. Exact diagonal prices in rank two

The terminal gives a functional equal to one on every h. At rank two this leaves exactly two types, and a change of row basis makes them the two units. Suppose their multiplicities are $k\ge l\ge1$. Write a,b,c for counts of labels 10,01,11, discarding zeros. Recovery for 10 is possible $a+\min(b,c)$ times, using singletons and pairs of the other types. This is exact because every recovery avoiding label 10 needs both other types. Likewise 01 has capacity $b+\min(a,c)$. Hence
$$a+b\ge k,\qquad a+c\ge k,\qquad b+c\ge l.$$
Adding gives $n\ge k+\lceil l/2\rceil$, attained at $(a,b,c)=(k-\lfloor l/2\rfloor,\lfloor l/2\rfloor,\lceil l/2\rceil)$. For two triples take labels 10,10,01,11,11. The first class uses positions {1}, {2}, {3,4}. The second uses {3}, {1,4}, {2,5}. This stage pays five products, three above rank. By itself this excludes a four-diagonal construction only.

## 3. Many independent triples

**Any label construction.** Let $t=n-r$. The matrix of labels spans all targets, so reorder and change basis to $[I\mid P]$, with t extra columns. The transformed targets need not be units. For a target h with three recoveries, split the three position masks as $(m_i,x_i)$ with $m_i=h+P x_i$. Both families of masks are pairwise disjoint. Write $\odot$ for coordinatewise multiplication. Summing $m_i\odot m_j=0$ over the three pairs gives
$$h=\sum_{i<j}(P x_i)\odot(P x_j).$$
The linear terms occur twice. Extra positions are disjoint, so no column is squared. Consequently the rank of **all** directions with $k_h\ge3$ is at most $\binom t2$.

**Independent types.** If all distinct directions are independent and every multiplicity is at most three, let g count triples. Take t least with $\binom t2\ge g$, also requiring $t\ge1$ if any pair occurs. This last constraint follows since a basis alone represents a nonzero target uniquely. These conditions are sufficient. Put the directions in unit coordinates. Allocate each triple a distinct pair of colors from t colors, each double a single color, and each singleton none. For each color form one shared diagonal containing one assigned site per class having that color. For a baseline row XOR the color diagonals of its class. One more diagonal adds its one remaining site and cancels the unwanted site in each other class sharing a color. No other class shares two colors. This realizes $n=r+t$ and attains the diagonal lower bound. For g triples alone this reduces the prior $g+1$ overhead to $\lceil(1+\sqrt{1+8g})/2\rceil$ for $g\ge1$.

## 4. A uniform upper bound for every two-call route

Each site appears in two folds or cancels within one, and also appears at the terminal. Use the graph with folds as vertices and sites as edges, including loops. Keep incidence rows except for one vertex per connected component. They are independent, since a vanishing row combination is constant on each component, and span the incidence rows by parity. Keep the terminal if it adds rank. Write s for the number of retained incidence rows and $e=r-s\in\{0,1\}$. Every h now has at most two incidence bits and an optional terminal bit.

For $s>0$ index those s rows by distinct edges of an auxiliary complete bipartite graph with side sizes a,b and $ab\ge s$. Minimize $a+b=\lceil 2\sqrt{s}\rceil$ by splitting the sum as evenly as possible. For $s=0$ take no vertices. Give a retained terminal its own isolated edge with two new endpoints. Let P have these row edges and one column per auxiliary vertex, with two ones in every row.

For each target choose disjoint red and blue vertex sets R and U, leaving other vertices blank. One requested edge gets opposite endpoint colors. Two sharing a vertex get one color at that vertex and the other at both neighbors. For two disjoint requested edges, give one red-left and blue-right and the other blue-left and red-right. Any cross edges now have identically colored endpoints. A terminal edge is colored independently if required. Thus $h=(P R)\odot(P U)$ using binary indicator vectors. In $[I\mid P]$ use the three masks
$$ (h,0),\quad (h+PR,R),\quad (h+PU,U). $$
They yield h and are disjoint because each coordinate in h is present in both PR and PU, and outside h at most one is present. Drop excess recoveries when fewer than three are needed. Each additional site beyond three gets a new dedicated label h. In particular,
$$S\le L+\lceil 2\sqrt{s}\rceil+2e+\sum_h\max(0,k_h-3).$$
Take the minimum with any other valid construction. The estimate is useful for many triple classes. It is an upper bound for unrestricted sharing. The matching order $\sqrt r$ on independent triples concerns the diagonal stage.

All labels and masks can be produced from the route using ordinary graph traversal, binary elimination and ordered loops. The number of positions is $O(m)$, the label and assignment arrays use $O(m^2)$ bits, and even comparing every pair of sites at every position uses only $O(m^3)$ indexed comparisons. These costs concern the diagonal stage. Building the full tensor bank still pays for its explicit output, which can be exponential. No cross-atom product, context choice or execution event is issued by the code argument.

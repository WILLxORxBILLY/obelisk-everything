"""Deterministic print edition of the nine-strand notes and standalone vector plate."""
from pathlib import Path
import os,re,subprocess
os.environ.update(SOURCE_DATE_EPOCH='1704067200',TZ='UTC')
root='https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/nonabelian-fusion-d92abba-6b38/new/nonabelian-fusion/'
header=r"""
\pdfinfoomitdate=1
\pdftrailerid{}
\pdfsuppressptexinfo=15
\usepackage{tikz,fancyhdr,titlesec}
\definecolor{sea}{HTML}{006961}
\definecolor{ink}{HTML}{15343E}
\definecolor{rust}{HTML}{A3391B}
\AtBeginDocument{\hypersetup{urlcolor=sea,linkcolor=sea}}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small\sffamily\bfseries\color{sea}OBELISK\quad /\quad NON-ABELIAN FUSION}
\fancyhead[R]{\small\sffamily\color{ink}NINE CONSTITUENTS\quad /\quad \thepage}
\fancyfoot[L]{\footnotesize\sffamily\color{ink}RESEARCH NOTE\quad /\quad PAPER PROOF\quad /\quad INDEPENDENT REVIEW PENDING}
\titleformat{\section}{\color{ink}\huge\bfseries}{}{0pt}{}
\titleformat{\subsection}{\color{sea}\Large\bfseries}{}{0pt}{}
\setlength{\headheight}{15pt}
\setlength{\emergencystretch}{3em}\raggedbottom
\widowpenalty=9000\clubpenalty=9000
"""
plate=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,draw=ink,text=ink,line width=.85pt,
dot/.style={circle,fill=sea,inner sep=2pt}, label/.style={font=\small\sffamily}]
\draw[sea,line width=1.4pt] (0,0)--(14.4,0);
\node[anchor=west,font=\sffamily\bfseries,text=sea] at (0,-.42) {01\quad THE SAME THREE UPPER PAIRS};
\foreach \j in {1,2,3}{
\pgfmathsetmacro{\x}{3.6*\j}
\draw (\x-.46,-1.18) -- (\x,-1.7) -- (\x+.46,-1.18);
\node[dot] at (\x,-1.7) {};
\node at (\x-.46,-.95) {$\tau$};
\node at (\x+.46,-.95) {$\tau$};
\draw[sea] (\x,-1.7)--(\x,-2.27);
\node at (\x,-2.54) {$U_{\j}$};
\node[text=rust] at (\x+1.10,-2.54) {$b_{\j}$};
}
\node[label] at (7.2,-3.16) {Resolve the upper charges to $\tau$. The three lower leaves remain single.};
\draw[ink!35] (0,-3.63)--(14.4,-3.63);
\node[anchor=west,font=\sffamily\bfseries,text=sea] at (0,-4.08) {02\quad TWO SEPARATE SPECIALIZATIONS};
\foreach \j in {1,2,3}{
\pgfmathsetmacro{\x}{.4+.84*\j}
\draw[sea] (\x,-5.08)--(2.08,-5.97);
\draw[rust] (\x+3,-5.08)--(5.08,-5.97);
\node at (\x,-4.86) {$U_{\j}$};
\node at (\x+3,-4.86) {$b_{\j}$};
\pgfmathsetmacro{\y}{6.7+2*\j}
\draw[sea] (\y-.37,-5.08)--(\y,-5.59);
\draw[rust] (\y+.37,-5.08)--(\y,-5.59);
\draw (\y,-5.59)--(10.7,-6.67);
\node at (\y-.37,-4.86) {$U_{\j}$};
\node at (\y+.37,-4.86) {$b_{\j}$};
\node[dot] at (\y,-5.59) {};
}
\node[dot] at (10.7,-6.67) {};
\draw (2.08,-5.97)--(5.08,-5.97);
\node[dot] at (2.08,-5.97) {};\node[dot] at (5.08,-5.97) {};
\node[fill=white] at (3.58,-5.97) {$1$};
\node[label] at (3.58,-7.05) {Rows $\cdot$ both triples in vacuum};
\node[label] at (10.7,-7.05) {Columns $\cdot$ three pair charges $\tau$};
\node at (7.2,-7.85) {The row and column lines satisfy $p=\mathrm{Tr}(URV)>0$ for every allowed transport.};
\draw[ink!35] (0,-8.42)--(14.4,-8.42);
\node[anchor=west,font=\sffamily\bfseries,text=sea] at (0,-8.9) {03\quad THE FOUR MISSING DIRECTIONS};
\foreach \x/\r/\c/\j in {0/1/sea/0,2.6/6/rust/1,6/10/sea/2,10.4/4/rust/3}{
\node[anchor=west] at (\x,-9.64) {$E_{\j}$};
\foreach \k in {1,...,\r}{\fill[\c] (\x+.26*\k,-10.25) circle (.094);}
\node[anchor=west,label] at (\x,-10.82) {Rank \r};
}
\node[anchor=west,label] at (0,-11.55) {Negative index $10=6+4$. The open disk in $\mathrm{Hom}(E_0,E_3)$ supplies the last four.};
\draw[ink!35] (0,-12.12)--(14.4,-12.12);
\node[anchor=west,font=\sffamily\bfseries,text=sea] at (0,-12.61) {04\quad WHICH CUTS CAN COEXIST?};
\node[label,anchor=west] at (0,-13.29) {Keep $U_1,U_2,U_3$ and choose the indicated column cuts.};
\foreach \j/\name in {0/000,1/001,2/010,3/011,4/100,5/101,6/110,7/111}{
\pgfmathsetmacro{\x}{4.35+1.32*\j}
\node at (\x,-14.05) {\small\ttfamily \name};
\fill[sea] (\x,-14.68) circle (.11);
\ifnum\j=0\fill[sea] (\x,-15.33) circle (.11);
\else\draw[rust,line width=1.3pt] (\x-.1,-15.43)--(\x+.1,-15.23) (\x-.1,-15.23)--(\x+.1,-15.43);\fi
}
\node[label,anchor=west] at (0,-14.05) {Column mask};
\node[label,anchor=west] at (0,-14.68) {Without row cut};
\node[label,anchor=west] at (0,-15.33) {With row cut};
\node[label,anchor=west] at (0,-16.05) {Nine common fixed loci. Each cross marks a choice containing incompatible splits.};
\draw[sea,line width=1.4pt] (0,-16.56)--(14.4,-16.56);
\end{tikzpicture}
\end{center}
"""
replace=dict(zip('∈≡→φδ⊗λ−τ⊕ζ≤ξ↦θπα≥σ',r'\in \equiv \to \varphi \delta \otimes \lambda - \tau \oplus \zeta \le \xi \mapsto \theta \pi \alpha \ge \sigma'.split()))
replace.update({'≠':r'\ne','ω':r'\omega'})
def texmath(m):
    t=m[0]
    t=t.replace('√λ',r'\sqrt{\lambda}').replace('√φ',r'\sqrt{\varphi}').replace('√5',r'\sqrt{5}')
    return ''.join(replace[c]+' ' if c in replace else c for c in t).replace(' $','$')
def read(name):
    s=Path(name+'.md').read_text()
    s=re.sub(r'`([a-f0-9]{32})([a-f0-9]{32})`',r'`\1`\\allowbreak`\2`',s)
    s=re.sub(r'\]\((?!https:)([^)]+)\)',r']('+root+r'\1)',s)
    s=re.sub(r'```text.*?```','\n[See the opening plate for the two boundary trees.]\n',s,flags=re.S)
    s=re.sub(r'\$\$.*?\$\$|\$[^$]+?\$',texmath,s,flags=re.S)
    for ch,k in replace.items():s=s.replace(ch,'$'+k+'$')
    return s
def raw(s):return '\n\n```{=latex}\n'+s+'\n```\n\n'
closing=r"""
\vspace{5mm}
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,text=ink,font=\sffamily\small,
paper/.style={anchor=west,text width=6.25cm,align=left},
checked/.style={anchor=west,text width=6.8cm,align=left}]
\draw[sea,line width=1.3pt] (0,0)--(15,0);
\node[anchor=west,font=\sffamily\Large\bfseries] at (0,-.65) {What the component proofs establish};
\node[anchor=west,text=rust,font=\sffamily\bfseries] at (0,-1.65) {PAPER INPUT};
\node[anchor=west,text=sea,font=\sffamily\bfseries] at (7.65,-1.65) {LEAN CONSEQUENCE};
\foreach \r in {0,...,7}{
\draw[ink!20] (0,{-2-1.96*\r})--(15,{-2-1.96*\r});
}
\foreach \r in {1,...,7}{
\draw[sea,->,line width=1pt] (6.82,{-1.02-1.96*\r})--(7.48,{-1.02-1.96*\r});
}
\node[paper] at (0,-2.98) {\textbf{O / Fixed nodes}\\Ribbon data, local variation and controlled flag oscillation};
\node[checked] at (7.65,-2.98) {\textbf{Fibers · Charts · Removable}\\Comb sectors, power descent and analytic removal under circle control};
\node[paper] at (0,-4.94) {\textbf{Q / First differential}\\Sphere transitions, local metrics, tree incidence and affine strata};
\node[checked] at (7.65,-4.94) {\textbf{Global · Skeleton · Horizon}\\Degree rigidity, named tree connectivity and global nonvanishing};
\node[paper] at (0,-6.90) {\textbf{O / Curvature}\\Isometric first arrow, local connection laws and attained maximum};
\node[checked] at (7.65,-6.90) {\textbf{Curvature · Chern · Maximum}\\Graded identities, two derivative tests and the sharp last-arrow estimate};
\node[paper] at (0,-8.86) {\textbf{O / Radial lift}\\Proper base, local field, speed, compact fibers and symmetries};
\node[checked] at (7.65,-8.86) {\textbf{Flow · Transport · Geometry}\\Time-one continuation, radial homotopy and fixed-space contraction};
\node[paper] at (0,-10.82) {\textbf{P / Named rotations}\\Effective charts, smoothing and continuation in the stratum};
\node[checked] at (7.65,-10.82) {\textbf{Support · Realization · Assembly}\\Subspace realization, persistence and simultaneous conjugacy};
\node[paper] at (0,-12.78) {\textbf{N / Last coefficient}\\Relative openness by transversality, radial paths and crossing splits};
\node[checked] at (7.65,-12.78) {\textbf{NineLink · Assembly}\\The row divisor exhausts the hyperplane preimage. The column star misses it.};
\node[paper] at (0,-14.74) {\textbf{N / Complete index}\\Charge supports, nonzero row entries and Gram coordinates};
\node[checked] at (7.65,-14.74) {\textbf{Blocks · Index · NineLink}\\Commutant pattern in both directions and the sharp quadratic factor six};
\draw[sea,line width=1.3pt] (0,-16.11)--(15,-16.11);
\end{tikzpicture}
\end{center}
"""
orbitplate=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,text=ink,font=\sffamily]
\draw[sea,line width=1.4pt] (0,0)--(14.5,0);
\node[anchor=west,font=\small\bfseries,text=sea] at (0,-.52) {03\quad NINE POINTS\quad /\quad THE PERIOD LINE};
\node[anchor=west,font=\LARGE] at (0,-1.38) {One pure motion detects a false germ};
\draw[ink,line width=1pt] (1,-3.35)--(13.5,-3.35);
\foreach \i in {0,...,6}{
\pgfmathsetmacro{\x}{1+\i*12.5/6}
\fill[ink] (\x,-3.35) circle (.08);
\ifnum\i=3\draw[ink] (\x,-3.35)--(\x,-2.38);\else
\ifodd\i\draw[ink] (\x,-3.35)--(\x,-2.38);\else
\draw[ink] (\x,-3.35)--(\x,-4.22);\fi\fi}
\draw[ink] (1,-3.35)--(0,-2.60) (13.5,-3.35)--(14.5,-2.60);
\draw[rust,line width=2.3pt] (3.083,-2.38) to[out=60,in=90] (5.17,-3.32)
to[out=-90,in=-120] (3.083,-3.32) to[out=70,in=-50] (5.17,-4.22);
\node[text=rust,anchor=west] at (6.2,-4.6) {$M=\sigma_3^2$};
\node[anchor=west] at (0,-5.52) {Local identity\quad $v_{\varnothing} v_{13} - v_1 v_3=0$};
\node[anchor=west] at (0,-6.13) {After continuation\quad $Q(Mv(s))-Q(Mv(t))=C s_1s_3(s_2-t_2)$,\quad $C\ne0$};
\draw[ink!35] (0,-6.75)--(14.5,-6.75);
\node[anchor=west,font=\LARGE] at (0,-7.65) {All 231 quadratic coordinates are needed};
\node[anchor=west,font=\small] at (0,-8.43) {Cumulative independent symmetric squares from the highest channel, modulo 31};
\draw[ink!25,dashed] (.2,-9.5)--(14.3,-9.5);
\draw[ink!45] (.2,-14.35)--(14.3,-14.35);
\foreach \j/\k in {0/1,1/7,2/28,3/72,4/133,5/186,6/215,7/226,8/230,9/231}{
\pgfmathsetmacro{\x}{.84+1.42*\j}
\pgfmathsetmacro{\y}{-14.35+4.85*\k/231}
\fill[sea] (\x-.42,-14.35) rectangle (\x+.42,\y);
\node[font=\small] at (\x,\y+.31) {\k};
\node[font=\small] at (\x,-14.73) {\j};}
\draw[rust,densely dashed,line width=1pt] (.2,-12.44)--(14.3,-12.44);
\node[anchor=west,font=\small,text=rust,fill=white,inner sep=3pt] at (.1,-12.12) {91 without last loop};
\node at (7.2,-15.37) {Number of adjacent crossing squares};
\draw[sea,line width=1.4pt] (0,-16.14)--(14.5,-16.14);
\end{tikzpicture}
\end{center}
"""

jetplate=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,text=ink,draw=ink,font=\sffamily,
  tail/.style={circle,fill=white,draw=ink,line width=1.1pt,minimum size=8mm},
  void/.style={tail,draw=rust,line width=2pt}]
\draw[sea,line width=1.4pt] (0,0)--(14.4,0);
\node[anchor=west,text=sea,font=\sffamily\bfseries] at (0,-.48)
  {05\quad THE PERIOD LINE AT THE BOUNDARY};
\node[anchor=west,font=\LARGE] at (0,-1.4) {A third-grade direction at fifth order};
\node[anchor=west] at (0,-2.15) {Nine original marks. Every dashed edge carries vacuum in the selected sector.};
\draw[rust,dashed,line width=1.3pt] (1.1,-3.45)--(3.5,-4.8)--(1.1,-6.15)
 (3.5,-4.8)--(6.1,-4.8)--(8.5,-3.45) (6.1,-4.8)--(8.5,-6.15);
\foreach \x/\y/\k in {1.1/-3.45/3,1.1/-6.15/2,8.5/-3.45/2,8.5/-6.15/2}
 \node[tail] at (\x,\y){\k};
\node[void] at (3.5,-4.8){0}; \node[void] at (6.1,-4.8){0};
\node[anchor=west,text width=4.4cm,align=left] at (9.7,-4.8)
 {Circles count original marks. Each orange ring lowers the grade by one.\\[9pt]
  Five vacuum edges\\Two empty components\\[6pt]$5-2=3$};
\draw[ink!30] (0,-7.18)--(14.4,-7.18);
\node[anchor=west,font=\Large] at (0,-8) {Dimensions gained at each order};
\fill[sea] (.2,-8.94) rectangle (.54,-8.6);
\node[anchor=west] at (.7,-8.77) {Primary jets};
\fill[rust] (4.5,-8.94) rectangle (4.84,-8.6);
\node[anchor=west] at (5,-8.77) {Hodge grades after the sector shift};
\draw[ink!40] (.15,-14.55)--(14.3,-14.55);
\foreach \i/\a/\b in {0/1/1,1/6/6,2/8/10,3/4/4,4/1/0,5/1/0}{
\pgfmathsetmacro{\x}{1.25+2.38*\i}
\pgfmathsetmacro{\y}{-14.55+.456*\a}
\pgfmathsetmacro{\z}{-14.55+.456*\b}
\fill[sea] (\x-.79,-14.55) rectangle (\x-.04,\y);
\fill[rust] (\x+.04,-14.55) rectangle (\x+.79,\z);
\node at (\x-.415,\y+.28){\a}; \node at (\x+.415,\z+.28){\b};
\node at (\x,-14.95){\i};}
\node[anchor=west] at (0,-15.87) {All sectors together span 21 dimensions. The highest line is immersive here.};
\draw[sea,line width=1.4pt] (0,-16.47)--(14.4,-16.47);
\end{tikzpicture}
\end{center}
"""

def loss_points():
    def pt(i):
        r = 1+i/100
        v = abs(r*(r-1)*(r-2))/(3*r**3+4*r**2+14*r-3)
        return f'({1.4+.031*i:.5f},{-15.7+44*v:.6f})'
    return ' '.join(map(pt,range(401)))

lawplate=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,text=ink,draw=ink,font=\sffamily]
\draw[sea,line width=1.4pt] (0,0)--(14.4,0);
\node[anchor=west,text=sea,font=\sffamily\bfseries] at (0,-.48)
  {06\quad FIVE LOCAL COMPARISONS};
\node[anchor=west,font=\LARGE] at (0,-1.4) {Each comparison rules out a different law};
\node[anchor=west] at (0,-2.13) {Each row proposes a ratio of three. Only the orange reading rejects it.};
\fill[sea!7] (0,-2.65) rectangle (14.4,-3.45);
\foreach \i/\k in {0/P,1/Q,2/L,3/M,4/V}{
  \node[text=sea] at (.74+1.24*\i,-3.05) {\bfseries \k};
  \foreach \j in {0,1,2,3,4}{
   \ifnum\i=\j
     \fill[rust] (.74+1.24*\i,-3.98-.81*\j) circle(.127);
   \else
     \draw[sea,line width=.8pt] (.74+1.24*\i,-3.98-.81*\j) circle(.081);
   \fi
  }
}
\draw[ink!35] (6.3,-2.65)--(6.3,-7.66);
\foreach \i/\k in {0/x,1/b,2/c,3/u}
  \node at (7.32+2*\i,-3.05) {$\k$};
\foreach \j/\a/\b/\c/\d in {0/{1/5}/{3/10}/{1/20}/{-9/20},1/{1/4}/{3/8}/{3/16}/{-9/16},2/{3/17}/{6/17}/{1/17}/{-9/17},3/{1/5}/{2/5}/{1/5}/{-3/5},4/{1/7}/{3/7}/{0}/{-3/7}}{
  \node at (7.32,-3.98-.81*\j) {$\a$}; \node at (9.32,-3.98-.81*\j) {$\b$};
  \node at (11.32,-3.98-.81*\j) {$\c$}; \node at (13.32,-3.98-.81*\j) {$\d$};
}
\draw[ink!35] (0,-7.66)--(14.4,-7.66);
\node[anchor=west] at (0,-8.2) {Averaging any subset realizes its failure pattern. All five pass at $r=2$.};
\node[anchor=west,font=\Large] at (0,-9.2) {Least possible maximum error};
\node[anchor=west] at (0,-9.92) {Normalized residuals at fixed exponent ratio $r>1$};
\foreach \v/\k in {0/0,1/0.025,2/0.050,3/0.075,4/0.100}{
  \draw[ink!22] (1.4,-15.7+1.1*\v)--(13.8,-15.7+1.1*\v);
  \node[anchor=east,font=\sffamily\small] at (1.28,-15.7+1.1*\v){\k};
}
\foreach \i in {1,2,3,4,5}
  \node at (-1.7+3.1*\i,-16.12) {\i};
\draw[sea,line width=1.7pt,line join=round] plot coordinates {""" + loss_points() + r"""};
\draw[sea,fill=white,line width=1pt] (1.4,-15.7) circle(.105);
\fill[sea] (4.5,-15.7) circle(.105);
\draw[rust,dashed] (7.6,-15.7)--(7.6,-14.00769)--(5.9,-14.00769);
\fill[rust] (7.6,-14.00769) circle(.115);
\node[anchor=east,text=rust] at (5.84,-14.00769) {$\delta(3)=1/26$};
\node[anchor=west] at (0,-17.03) {The excluded ratio one also has limiting error zero. Precision alone can mislead.};
\draw[sea,line width=1.4pt] (0,-17.65)--(14.4,-17.65);
\end{tikzpicture}
\end{center}
"""


bridgeplate=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,text=ink,draw=ink,font=\sffamily]
\draw[sea,line width=1.4pt] (0,0)--(14.4,0);
\node[anchor=west,text=sea,font=\sffamily\bfseries] at (0,-.48)
  {07\quad THE TWO PIVOTS};
\node[anchor=west,font=\LARGE] at (0,-1.4) {Every positive order has a second witness};
\node[anchor=west] at (0,-2.15) {Heights are the six exponents of the ratio monomial, padded by zeros.};
\foreach \i in {0,1,2,3}{
 \draw[ink!18] (1.1,-6.35+1.02*\i)--(13.5,-6.35+1.02*\i);
 \node at (.62,-6.35+1.02*\i) {\small \i};
}
\foreach \i/\h in {0/0,1/0,2/2,3/1,4/3,5/1,6/0,7/0}{
  \draw[ink!25] (1.32+1.68*\i,-6.35) -- (1.32+1.68*\i,-6.35+1.02*\h);
  \node at (1.32+1.68*\i,-6.85) {$m_{\i}$};
}
\draw[ink!45,line width=1pt] (1.32,-6.35)--(3,-6.35)--(4.68,-4.31)--(6.36,-5.33)
  --(8.04,-3.29)--(9.72,-5.33)--(11.4,-6.35)--(13.08,-6.35);
\draw[rust,line width=2pt] (3,-6.35)--(4.68,-4.31);
\draw[sea,line width=2pt] (9.72,-5.33)--(11.4,-6.35);
\foreach \i/\h in {0/0,1/0,2/2,3/1,4/3,5/1,6/0,7/0}
  \fill[ink] (1.32+1.68*\i,-6.35+1.02*\h) circle (.082);
\node[text=rust,fill=white] at (3.03,-4.19) {First rise};
\node[text=sea,fill=white] at (11.37,-4.93) {Last fall};
\node[anchor=west] at (0,-7.69) {Omit site 1 and site 5 still detects this coefficient. Omit 5 and site 1 does.};
\draw[ink!30] (0,-8.24)--(14.4,-8.24);
\node[anchor=west,font=\Large] at (0,-9.04) {Which labels admit a consistent repair?};
\node[anchor=west] at (0,-9.82) {Filled circles are vacua. Orange edges join two vacua.};
\foreach \y/\lab in {11/Legal path,13/Failed comparisons,15/Incorrect endpoints}{
 \draw[ink!35,line width=1.3pt] (.55,-\y)--(8.95,-\y);
 \node[anchor=west] at (9.65,-\y) {\lab};
}
\draw[rust,line width=2pt] (2.95,-13)--(5.35,-13) (.55,-15)--(8.95,-15);
\foreach \i in {0,...,7}{
 \foreach \y in {11,13,15}\draw[sea,fill=white] (.55+1.2*\i,-\y) circle(.175);
 \fill[sea] (.55+1.2*\i,-15) circle(.175);
}
\foreach \i in {1,3,5}\fill[sea] (.55+1.2*\i,-11) circle(.175);
\foreach \i in {2,3,4}\fill[sea] (.55+1.2*\i,-13) circle(.175);
\node[text=rust] at (2.95,-13.57) {$-1$};
\node[text=rust] at (5.35,-13.57) {$+1$};
\node[anchor=west] at (0,-16.23) {The bracket sees changes in adjacent products. The first and last rows};
\node[anchor=west] at (0,-16.86) {both have constant products. Only the first starts with an active label.};
\draw[sea,line width=1.4pt] (0,-17.65)--(14.4,-17.65);
\end{tikzpicture}
\end{center}
"""

def build(folder):
    note='# The nine-strand obstruction\n\nArbitrary constituent braids on the three-column Fibonacci grid at fixed vacuum. Under the represented cell inclusion the complete index is **six at every word length**.\n\n'+raw(plate)
    note+='The index follows on the three-pair fixed locus. A separate transport proof identifies the whole algebra diagram. The audit includes the classification of finite subgroups, an independent residue argument and tests of the sharp curvature bound.\n'
    for name in ['NINE','THICKENING','GLOBAL','SCREENS','BLOWUP','COVER-TREES','VARIATION','METRIC','POLAR','PERIOD','YANG-AUDIT','SEWING','PIVOT','FORCE','BRIDGE','EXCHANGE','HARMONIC','AUDIT','NINE-CHECKS','REFEREE']:note+=raw(r'\clearpage' if name!='NINE-CHECKS' else r'\medskip')+(raw(orbitplate+r'\clearpage') if name=='PERIOD' else raw(jetplate+r'\clearpage') if name=='SEWING' else raw(lawplate+r'\clearpage') if name=='FORCE' else raw(bridgeplate+r'\clearpage') if name=='BRIDGE' else '')+read(name)
    note=note.replace('## Reproduction\n',raw(r'\clearpage')+'## Reproduction\n')+raw(closing)
    (folder/'header.tex').write_text(header)
    cmd=['pandoc','--from=markdown+tex_math_dollars','--to=latex','--standalone','-H','header.tex','-V','geometry:margin=23mm','-V','fontsize=11pt','-V','papersize=a4','-o','proof.tex']
    subprocess.run(cmd,cwd=folder,input=note.encode(),check=True)
    for _ in range(2):
        data=subprocess.run(['pdflatex','-halt-on-error','-interaction=nonstopmode','proof.tex'],cwd=folder,stdout=subprocess.PIPE)
        if data.returncode:raise ValueError(data.stdout.decode(errors='replace')[-1200:])
    for l in (folder/'proof.log').read_text().splitlines():
        if 'Overfull' in l or 'Missing character' in l:print(l)
    Path('nine.pdf').write_bytes((folder/'proof.pdf').read_bytes())
if __name__=='__main__':
    from tempfile import TemporaryDirectory
    with TemporaryDirectory() as td:build(Path(td))

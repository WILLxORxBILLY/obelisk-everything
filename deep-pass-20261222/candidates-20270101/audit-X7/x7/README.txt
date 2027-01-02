Audit X7 scripts (own code; common.py/opt.py copied from audit19/x5 and extended with exact high-precision constructions).
t01_firstorder   step (ii): A' formula at 60 digits on 60 cases (a_i = 0, b_j = 0, repeated b, complex structures...)  -> t01_firstorder.log
t02_zeroset      step (iii): general zero-set points built with exact structure; exact split; B' formula            -> t02_zeroset.log
t03_analytic     step (i): complex eps, branch independence, contour Taylor coefficients, radius estimates          -> t03_analytic.log
t04_break        B' map (negative off the zero set), near-zero-set tests at eps down to 1e-12, psi minimization    -> t04_break.log
t05_open_region  what the theorem leaves open: least ratio on {some eigenvalue in [d, 1-d]} versus the box          -> t05_open_region.log
make_jsonl.py    writes ../X7.jsonl (quotes checked against lines_138_144.txt, line_137.txt, state_174.txt, writeup_692.txt)

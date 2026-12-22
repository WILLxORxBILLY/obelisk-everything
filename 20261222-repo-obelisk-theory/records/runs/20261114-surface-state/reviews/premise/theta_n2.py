# Scratch (premise review, tracker #226): which theta_0 puts "whole cells, every rate one, n=2" in S1's family at w=1/2?
from fractions import Fraction as F
w = F(1, 2)
p0 = F(1) * w          # (a): r((0,0)->(1,0)) = p0/w = 1
q1 = F(1) * (1 - w)    # (a): r((1,1)->(1,0)) = q1/(1-w) = 1
th_from_down = (F(1) - q1) / (1 - w)   # (d): r((1,0)->(0,0)) = q1 + (1-w) theta = 1
th_from_across = (F(1) - p0) / w       # (d): r((1,0)->(1,1)) = p0 + w theta = 1
print("p0", p0, "q1", q1, "theta from (d) down:", th_from_down, "across:", th_from_across)

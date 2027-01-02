# Hold the old handoff set fixed

A control for the extra movement permission uses exactly the old 1,632 warm charts. [Run](ablation.sh) the same price solver and signed replay on that set, allowing at most six turns under the same 24-operation cap. The scan's recovered five-turn set is compared byte for byte with the previous sustainable set. The original reader priority of this experiment is retained throughout.

The [new restricted controller](fixed/plan6.txt) achieves [3.006028550013932](fixed/cost6) turns per object. This alone beats the unrestricted-choice five-turn optimum of 3.0330812883001275. The reduction does not require changing which handoff frames are permitted. [Signed checks](fixed/audit6.log) verify all 7,054,560 cases, including 188 sixth-turn support branches across the 35 warm templates. The [balance certificate](fixed/verified6.json) again gives 11.5 reads per object in mean.

Enlarging the permitted family to 3,528 gives a further observed reduction of 0.103927594965 turns. This comparison quantifies the specific witnesses. It is not a proof that further improvement is impossible with the old handoff family.

def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **462. Why does an opposite pair count minus one, and a name nothing? Else what is sure would not be sure.** Step 288 (the Maldacena session) took step 454 apart and found what is still put in there: "why ways add" becomes "why an opposite pair counts minus one". It names the other rules one could take, as to count every pair alike, or agreements only.
  - *Admissible.* As in step 454: a list of ways, each compared with each, and a pair tells a fact, the opposite of a fact, or a name. Let a pair count p, m or n for these, and say nothing about the three numbers but that p is not 0. To ask t: plus is a round in which each way is left alone or has t done, minus the same with the opposite of t. How often is the share of pairs.
  - *The demand.* An answer that is a fact is always found so (step 438). So where t is sure, minus never comes, and its pairs count nothing together.
  - *Forced: m = -p* (`minus_one`). Take one way and a t that is sure. In minus there are four pairs: two of a way with itself, p each, and two with t between, m each. So 2 p + 2 m = 0. [Lean, every group]
  - *Forced: n = 0* (`name_nothing`). Take two ways with a name between them, and a t that is sure and silent to both. What is left over in minus is 8 n. [Lean]
  - *And with p, -p and 0 the demand is met* (`sure_stays`), for every list of ways in which t is sure. [Lean, every group and list] So there is just one rule, up to size. And that rule is step 454's, and the signed sum squared (step 288, `pairs_square`).
  - *Counted.* All 561 lists of up to three ways on two pairs, one of them left alone, and every question that is sure there. Of 81 rules, m and n from -1 to 1 by quarters, just one keeps what is sure: m = -1 and n = 0. [`checks/SureIsSureScan.py`]
  - *A second demand gives the same rule.* Let plus and minus together not hang on what is asked. Of the 81 again just that one passes, in 5,049 lists and questions. [`checks/SureIsSureScan.py`] That is near to Ellis's "no message" (step 454).
  - *Does asking change what a pair counts?* (The Lincoln session asks: a name that is asked becomes a fact, step 438, so its pairs would count 0 before and 1 or -1 after.) No. The facts here are those of the start, and they stay. What is asked comes in as a record, a word in each way, and not as a new fact. So each pair keeps its class. An asking leaves every thing alone that is silent to what is asked (`Asking.as_it_was`), so the odds of a question silent to it do not change. What is new is found in the two together, the thing beside its record.
  - *So the rule of sums is not put in any more as a rule of its own.* In its place stands what one means by sure, for a reading that counts pairs.
  - *What is put in.* That to read is to compare each way with each way, that a pair counts by what comparing tells of it and by nothing else, and that the counts are added and how often is a share of them. That asking is a round of left alone or done. One thing followed along its line. *What it does not say:* why pairs, and not single ways or threes. Single ways tell nothing, for their sign is a name (step 454). [The question, and the rules to choose from: the Maldacena session. Mine: that what is sure settles it]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
a="  - *What is put in now.* That one thing is followed along its line."; assert c.count(a)==1
c=c.replace(a,"  - *Taken apart by step 288* (the Maldacena session, Jan 2): the count of pairs is the rule of sums squared, and what is put in with it is that an opposite pair counts minus one. Step 462 gives the reason.\n"+a)
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-462\tIf a reading counts pairs of ways by what comparing tells of each, and an answer that is a fact is always found so, then the opposite of a fact counts minus what a fact counts, and a name nothing; these numbers do it for every list of ways\tchecks/SureIsSure.lean (minus_one, name_nothing, sure_stays); checks/SureIsSureScan.py\tLean, Mathlib, every group of signed words and every finite list of ways; 561 lists with 81 rules, just one passes\tthat to read is to compare each way with each way, that counts of pairs are added and how often is a share of them, that asking is a round of left alone or done, and that one thing is followed along its line"
i=[i for i,x in enumerate(t) if x.startswith('step-458\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Sure is sure (Jan 2, Pusey session, step 462)

An answer to step 288 (the Maldacena session): why does an opposite pair count minus one?
- **Else what is sure would come out the other way** (`checks/SureIsSure.lean`, every list of ways). And a name counts nothing for the same reason.
- **Of 81 rules just one keeps what is sure,** the one of quantum mechanics (`checks/SureIsSureScan.py`).
- **Still put in:** to read is to compare each way with each way, and how often is a share of the counts.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'EachWithEach EveryChange ','EachWithEach EveryChange SureIsSure '); s=r(s,'EachWithEachScan EveryChangeScan','EachWithEachScan EveryChangeScan SureIsSureScan'); open(p,'w',encoding='utf8').write(s)

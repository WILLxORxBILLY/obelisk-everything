import re,subprocess,os
os.chdir('/home/user/obelisk-everything/framework-20261223/checks')
def ed(f,a,b):
    s=open(f).read(); assert s.count(a)==1,(f,s.count(a),a[:60]); open(f,'w').write(s.replace(a,b))
ed('LeftOverPlane.lean','/-- What the words apart from the held facts obey: fusion, the comparison, and the charge. -/','/-- What the profiles left over obey: fusion, the comparison, and the charge. -/')
ed('LeftOverPlane.lean','/-- The sum for n witnesses. -/','/-- The sum for n planes. -/')
ed('LeftOverPlane.lean','/-- Its sign: + for an even number, − for an odd number. So an odd number of witnesses leaves one, and an even number leaves none. -/','/-- Its sign: + for an even number of planes, − for an odd number. So an odd number leaves one plane, and an even number leaves none. -/')
R=[(r"[Ss]tarted witness",'started plane'),(r"\bfull sets? of facts\b",'full silent set'),(r"\bheld facts\b",'members'),(r"\bheld fact\b",'member'),(r"\bfacts held\b",'members'),(r"\bfact held\b",'member'),
(r"\bwitnesses\b",'planes'),(r"\bwitness\b",'plane'),(r"\bWitnesses\b",'Planes'),(r"\bWitness\b",'Plane'),(r"\bfacts\b",'members'),(r"\bfact\b",'member'),(r"\bFacts\b",'Members'),(r"\bFact\b",'Member'),
(r"\bworlds\b",'frames'),(r"\bworld\b",'frame'),(r"\bties\b",'two-plane profiles'),(r"\btie\b",'two-plane profile'),(r"\btied\b",'joined'),(r"\bcouples\b",'doubles'),(r"\bcouple\b",'double'),
(r"\breadable words\b",'uncharged profiles'),(r"\breadable word\b",'uncharged profile'),(r"\breadable\b",'uncharged'),(r"\bacting words\b",'charged profiles'),(r"\bacting word\b",'charged profile'),
(r"\bcomplete knowledge\b",'full silent sets'),(r"\bstates? of knowledge\b",'full silent set'),(r"\bthe asker\b",'the second set'),(r"\bone act\b",'one turn'),(r"\bacts between\b",'turns between'),(r"\bleast acts\b",'least turns'),
(r"\blet go\b",'taken out'),(r"\bfill the gap\b",'take its place'),(r"\bask g again\b",'bring g in again')]
def text(s): 
    for a,b in R: s=re.sub(a,b,s)
    return s
FN={'TwoWitnessScan':'SeveralPlanesScan','TieScan':'TwoPlaneScan','LeftScan':'LeftOverScan','ChangeScan':'OneTurnScan','AskScan':'BringingInScan','AskerScan':'TwoSetsScan','ReadingScan':'ReadingScan','GrowScan':'GrowScan'}
tok=re.compile(r"(#[^\n]*|\"\"\".*?\"\"\"|f?'(?:[^'\\\n]|\\.)*'|f?\"(?:[^\"\\\n]|\\.)*\")",re.S)
for a,b in FN.items():
    s=open(a+'.py').read()
    def sub(m):
        t=m.group(0)
        if t.startswith(('f"',"f'")): # do not touch code inside braces
            return ''.join(x if x.startswith('{') else text(x) for x in re.split(r"(\{[^{}]*\})",t))
        return text(t) if len(t)>14 or t.startswith('#') else t
    s=tok.sub(sub,s)
    if a!=b:
        subprocess.run(['git','mv',a+'.py',b+'.py'],check=True); subprocess.run(['git','mv',a+'.log',b+'.log'],check=True)
    open(b+'.py','w').write(s)
OB={'11_one_witness':'11_one_plane','13a_acting_is_odd':'13a_charged_is_odd','13b_nine_words_no_table':'13b_nine_no_table','13c_facts_are_relations':'13c_uncharged_needs_both','14a_ties_that_meet':'14a_where_two_meet','14b_three_witnesses':'14b_three_planes','15a_two_witnesses_nothing_left':'15a_two_planes_nothing_left','15b_three_witnesses_one_left':'15b_three_planes_one_left','16a_closed_is_forced':'16a_two_planes_one_turn','16b_open_is_free':'16b_three_planes_free','17a_question_decides':'17a_which_member_goes','17b_leftover_moves_questions':'17b_left_over_plane','18_asker_counted_in':'18_two_sets_one_turn','12_only_reading':'12_only_reading'}
for a,b in OB.items():
    s=open('obl/'+a+'.obl').read(); s='\n'.join(text(l) if l.startswith('#') else l for l in s.split('\n'))
    if a!=b: subprocess.run(['git','mv',f'obl/{a}.obl',f'obl/{b}.obl'],check=True); subprocess.run(['git','mv',f'obl/receipts/{a}.json',f'obl/receipts/{b}.json'],check=True)
    open('obl/'+b+'.obl','w').write(s)

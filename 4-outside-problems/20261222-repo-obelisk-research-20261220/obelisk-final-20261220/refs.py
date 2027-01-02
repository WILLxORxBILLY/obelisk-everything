import re
from pathlib import Path
def reference_sets():
 s=Path('../frontier-second-pass-20261220/Audit.md').read_text()
 coords={'01':('01',[0,1,2]),'02':('02',[0,1,8,12]),'03':('03',[0,1,2]),'04':('04',[0,1,4,6]),'05':('05-14',[0,1,2,4,5]),'06':('06',[0,1,2]),'07':('07',[0,1]),'08':('08',[0,1,2]),'09':('09',[0,1,2]),'10':('10',[0,1]),'12':('12-15',[0,3,4,5]),'13':('13',[0,1,2]),'14':('05-14',[0,8,9,10]),'15':('12-15',[8,9,10,11,14]),'16':('16a',[0,1,6,7]),'S1':('Priority',[6,7,8,10]),'S2':('NPT',[0,1,2,4]),'S10':('Spin',[0,1,5,6]),'D11':('11',[0,1,2]),'S14':('Priority',[0,1,3])}
 d={}
 for k,(exhibit,ind) in coords.items():
    t=s.split('id="e'+exhibit+'"')[1].split('<a id=')[0]
    refs=re.findall(r'\[([^\]\n]{5,155})\]\((https?://[^ ]+?)\)',t)
    d[k]=['['+refs[i][0]+']('+refs[i][1]+')' for i in ind]
 d['01']+=['[Vollbrecht–Werner, Eqs. 38–39](https://arxiv.org/pdf/quant-ph/0010095#page=10)','[Mukherjee, Son and Bhattacharya, Eqs. 2.4–2.5](https://arxiv.org/pdf/2005.03631#page=5)']
 d['S10']+=['[Gigena et al., Eqs. 64–65](https://arxiv.org/pdf/2612.02613#page=15)']
 d['11']=['[Witsenhausen, 1976](https://doi.org/10.1109/TIT.1976.1055607)','[Nayak, Theorem 2.3](https://arxiv.org/pdf/quant-ph/9904093#page=2)','[Bluhm–Rauber–Wolf](https://arxiv.org/abs/1708.04898)']
 for k in ('B03a','B03b','B03c'):
    d[k]=['[Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2)','[Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)']
 return d

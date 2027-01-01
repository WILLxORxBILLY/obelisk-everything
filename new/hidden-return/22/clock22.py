"""Blind effective-hit cycles. The period test uses only signed endpoint recurrence."""
import json,csv,math
from relay import *
def minimum(wide,H):
    delta=H-8
    return 1+delta if wide else 2*((delta//2+1)//2)+1
data=json.load(open('data/routes.json'))
def main():
    with open('data/clocks.csv','w') as file:
        w=csv.writer(file,lineterminator='\n')
        w.writerow(['horizon','square_period','complete_period'])
        for H in range(8,265):
            results=[]
            for wide,menu in enumerate([small,full]):
                n=H-8;policy=minimum(wide,H)
                assert policy==next(p for p in range(1,H+1)if math.lcm(p,2-wide)>n)
                if H<=16:
                    hits=[j-8 for j,_,_,a,*rest in data[['normal','complete'][wide]]['layers'] if 8<j<=H and a]
                    assert hits==list(range(2-wide,n+1,2-wide))
                    assert policy==next(p for p in range(1,H+1) if all(j%p for j in hits))
                results.append(policy)
            w.writerow([H]+results)
    print('257 horizons verified against period search, through 16 also against exact signed counts')
if __name__=='__main__':main()

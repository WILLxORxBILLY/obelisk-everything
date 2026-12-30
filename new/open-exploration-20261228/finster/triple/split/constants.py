"""Independent rational checks of the scalar budgets used in Report 39."""
from fractions import Fraction as Q
if not __debug__: raise SystemExit('assertions required')
assert Q('.833')/3+Q('.556')<Q('.834')
assert Q('.04002')+Q('.001')+Q('1.668')**2/5200<Q('.042')
assert (Q('.8')+Q(4,27))*Q('.042')/Q('.833')<Q('.22')**2
assert Q('.42')*Q('.18')*Q('1.05')<Q('.08')
assert Q('.18')*21/5==Q('.756')
assert Q(1,9-Q(50,9))<=Q('.291')
assert Q('.291')*Q('1.5')*Q('.88')+Q('.25')*Q('.32')<Q('.5')
assert (Q('.0014')-Q('.00001'))*(208-Q('.931')-Q('.00001'))*4>(Q('1.07')+Q('.00002'))**2
assert Q('.0014')>Q('.001')
assert Q('.002')+Q('11.39')/192<Q(1,16)
assert Q('5.1')<3*Q('1.89')
assert Q('1.414')**2<2 and Q('1.582')**2>Q('2.5')
assert 1+Q('1.414')-Q(1,16)>Q('2.35')
assert (Q('1.582')+Q(1,16))**2-1<Q('1.71')
assert Q('1.71')*(1/Q('2.35')+1/Q('.35'))<6
assert Q('5.1')**2/(2*Q('.89')**2)<17
assert Q('10')+Q(17,8)<13
assert Q('1.36')*Q('.994')>Q('.36')*Q('3.5')
assert Q('1.36')*Q('3.5')<5
assert Q('.14')*10+115+Q('5.1')/2+Q('.18')*12*Q('2.5')<125
assert 2/Q('1.414')+2+4*Q('1.582')<10
assert (1+Q('1.582'))**3<18
assert 7+25+Q('.36')*17<40
assert 19+Q('.36')*13+Q('.18')*160*Q('2.5')<192
assert (40+1300*Q('2.5')**2*12**2)*4<4700000
assert (1+Q('1.582'))**2<Q('6.67')
assert Q('1.875')+3*Q('6.67')/2+Q('.36')*Q('9.25')<Q('15.5')
assert Q(1,20000)/4700000==Q(1,94000000000)
assert Q(1,20000)/31==Q(1,620000)
print('PASS scalar checks')

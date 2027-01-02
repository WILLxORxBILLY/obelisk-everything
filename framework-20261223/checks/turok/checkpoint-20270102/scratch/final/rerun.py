"""Runs every script, a few at a time, and reports the exit code. Outputs go to *.new next to the saved logs."""
import subprocess,sys,os,time,concurrent.futures as cf
here=os.path.dirname(os.path.abspath(__file__))
J=[('1-cells',['run_checks.py']),('2-interaction',['decay.py']),('2-interaction',['push_checks.py']),('2-interaction',['run_obl.py','Push_1_Free.obl']),('2-interaction',['run_obl.py','Push_2_TurnedOn.obl']),
('3-einstein-term',['one_way.py']),('3-einstein-term',['backgrounds.py']),('3-einstein-term',['scaling.py']),('3-einstein-term',['tree.py']),('3-einstein-term',['run_obl.py','Einstein.obl']),
('4-constraints',['modes.py']),('4-constraints',['scalars.py']),('4-constraints',['desitter.py']),('4-constraints',['run_obl.py','Constraint.obl']),
('5-spin2',['cubic.py']),('5-spin2',['checks.py']),('5-spin2',['run_obl.py','Spin2.obl']),
('6-vacuum',['identity.py']),('6-vacuum',['worlds.py']),('6-vacuum',['scan.py']),('6-vacuum',['scan2.py']),('6-vacuum',['restrict.py']),('6-vacuum',['run_obl.py','Vacuum.obl']),
('7-search',['anomaly.py']),('7-search',['rate.py']),('7-search',['poles.py']),('7-search',['search.py']),('7-search',['run_obl.py','Search.obl']),
('8-tower',['string_tower.py']),('8-tower',['positive.py']),('8-tower',['noghost.py']),('8-tower',['rivals.py']),('8-tower',['run_obl.py','Tower.obl']),
('9-many',['six.py']),('9-many',['scan6.py']),('9-many',['rigid.py']),('9-many',['memory.py']),('9-many',['run_obl.py','Many.obl']),
('10-closed',['closed.py']),('10-closed',['changes.py']),('10-closed',['isolate.py']),('10-closed',['verify.py']),('10-closed',['robust.py']),('10-closed',['run_obl.py','Closed.obl']),
('11-space',['donut.py']),('11-space',['circle.py']),('11-space',['twins.py']),('11-space',['waves.py']),('11-space',['run_obl.py','Space.obl']),
('12-matter',['menu2.py']),('12-matter',['energy.py']),('12-matter',['hot.py']),('12-matter',['count.py']),('12-matter',['run_donut.py','Donut_1_Refine.obl']),('12-matter',['run_donut.py','Donut_2_Turns.obl']),('12-matter',['run_donut.py','Donut_3_Rules.obl']),('12-matter',['run_donut.py','Donut_4_Signs.obl']),('12-matter',['donut_control.py']),('12-matter',['run_obl.py','Matter.obl']),
('13-sign',['turns.py']),('13-sign',['control.py']),('13-sign',['run_obl.py','Sign_1_Law.obl']),('13-sign',['run_obl.py','Sign_2_Eight.obl']),('13-sign',['run_obl.py','Sign_3_Sixteen.obl']),('13-sign',['run_obl.py','Sign_4_Total.obl']),
('14-size24',['codes24.py']),('14-size24',['entropy24.py']),('14-size24',['pairs.py']),('14-size24',['lattices24.py']),('14-size24',['control.py']),('14-size24',['run_obl.py','Size24_1_Keep.obl']),('14-size24',['run_obl.py','Size24_2_Nine.obl']),
('15-size16',['bits16.py']),('15-size16',['real16.py']),('15-size16',['wide16.py']),('15-size16',['shannon16.py']),('15-size16',['switch16.py']),('15-size16',['control.py']),('15-size16',['run_obl.py','Size16_1_Switch.obl']),
('16-carry',['carry.py']),('16-carry',['blind.py']),('16-carry',['converge.py']),('16-carry',['control.py']),('16-carry',['run_obl.py','Carry_1_Readers.obl']),
('17-gauss',['roots.py']),('17-gauss',['renyi.py']),('17-gauss',['control.py']),('17-gauss',['run_obl.py','Gauss_1_Weights.obl']),
('18-compare',['compare.py']),('18-compare',['exact.py']),('18-compare',['control.py']),('18-compare',['run_obl.py','Compare_1_Lift.obl']),
('19-bound',['finite.py']),('19-bound',['control.py']),('19-bound',['run_obl.py','Bound_1_Carry.obl']),
('20-cells',['cells.py']),('20-cells',['control.py']),('20-cells',['run_obl.py','Cells_1_Digits.obl']),
('21-size',['places.py']),('21-size',['half.py']),('21-size',['control.py']),('21-size',['run_obl.py','Size_1_Places.obl']),
('22-finite',['carryroots.py']),('22-finite',['stage2.py']),('22-finite',['control.py']),('22-finite',['run_obl.py','Stages_1_Finite.obl']),
('23-signs',['signs.py']),('23-signs',['stages.py']),('23-signs',['direct.py']),('23-signs',['control.py']),('23-signs',['run_obl.py','Signs_1_Stages.obl']),
('24-stage3',['run3.py']),('24-stage3',['control.py']),('24-stage3',['run_obl.py','Digits_1_Stages.obl']),
('25-why1',['why1.py']),('25-why1',['control.py']),('25-why1',['run_obl.py','Why_1_Parts.obl']),
('26-balance',['orbits.py']),('26-balance',['run_balance.py']),('26-balance',['control.py']),('26-balance',['run_obl.py','Balance_1_Parts.obl']),
('27-four',['run4.py']),('27-four',['control.py']),('27-four',['run_obl.py','Four_1_Parts.obl']),
('28-hide',['hide.py']),('28-hide',['control.py']),('28-hide',['run_obl.py','Hide_1_Signs.obl']),
('29-allcodes',['allcodes.py']),('29-allcodes',['blocks.py']),('29-allcodes',['walk32.py']),('29-allcodes',['verify32.py']),('29-allcodes',['swaps.py']),('29-allcodes',['control.py']),('29-allcodes',['run_obl.py','Codes_1_Swap.obl']),
('30-lift',['run_lift.py']),('30-lift',['control.py']),('30-lift',['run_obl.py','Lift_1_Levels.obl']),
('31-search',['partA.py']),('31-search',['partB.py']),('31-search',['control.py']),('31-search',['run_obl.py','Search_1_Pairs.obl']),
('32-build48',['run48.py']),('32-build48',['control.py']),('32-build48',['run_obl.py','Build_1_Pair48.obl']),
('33-glue',['run_glue.py']),('33-glue',['control.py']),('33-glue',['run_obl.py','Glue_1_Parts.obl']),
('34-steer',['run_match.py']),('34-steer',['control.py']),('34-steer',['run_obl.py','Match_1_Pair48.obl']),
('35-stage2',['check16.py']),('35-stage2',['pair2.py']),('35-stage2',['control.py']),('35-stage2',['run_obl.py','Stage2_1_Pair48.obl']),
('36-multiples',['run_mult.py']),('36-multiples',['control.py']),('36-multiples',['run_obl.py','Explain_1_Stage2.obl']),
('37-ten',['run_ten.py']),('37-ten',['control.py']),('37-ten',['run_obl.py','Ten_1_Cells.obl']),
('38-congruence',['run_cong.py']),('38-congruence',['control.py']),('38-congruence',['run_obl.py','Block_1_Tests.obl']),
('39-swaprule',['multiple.py']),('39-swaprule',['swaprule.py']),('39-swaprule',['content.py']),('39-swaprule',['control.py']),('39-swaprule',['run_obl.py','Swap_1_Rule.obl']),
('40-nextlevel',['run_next.py']),('40-nextlevel',['control.py']),('40-nextlevel',['run_obl.py','Next_1_Level.obl']),
('41-trule',['tmod.py']),('41-trule',['orbits16.py','d4^4 d8^2 d10','60']),('41-trule',['npq.py']),('41-trule',['npall.py']),('41-trule',['control.py']),('41-trule',['run_obl.py','Trule_1_Steps.obl']),
('42-placerule',['proof.py']),('42-placerule',['proof2.py']),('42-placerule',['glue.py']),('42-placerule',['mod4.py']),('42-placerule',['control.py']),('42-placerule',['run_obl.py','Place_1_Rule.obl']),
('43-tbuckets',['bucket1.py']),('43-tbuckets',['buckets.py']),('43-tbuckets',['split.py']),('43-tbuckets',['control.py']),('43-tbuckets',['run_obl.py','Bucket_1_Parts.obl']),
('44-bucket2',['bucket2k.py']),('44-bucket2',['validate2.py']),('44-bucket2',['control.py']),('44-bucket2',['run_obl.py','Bucket_2_Parts.obl']),
('45-bucket4',['lister.py']),('45-bucket4',['bucket4c.py']),('45-bucket4',['validate4.py']),('45-bucket4',['control.py']),('45-bucket4',['run_obl.py','Bucket_4_Parts.obl']),
('46-bucket8',['bucket8.py','i']),('46-bucket8',['bucket8.py','iii']),('46-bucket8',['bucket8diag.py']),('46-bucket8',['bucket8par.py']),('46-bucket8',['triples.py']),('46-bucket8',['t8all.py']),('46-bucket8',['validate8.py']),('46-bucket8',['control.py']),('46-bucket8',['run_obl.py','Bucket_8_Parts.obl']),
('47-parity',['parity.py']),('47-parity',['crule.py']),('47-parity',['lprime.py']),('47-parity',['control.py']),('47-parity',['run_obl.py','Trule_2_Proof.obl']),
('48-three',['rand3.py']),('48-three',['triangles.py']),('48-three',['control.py']),('48-three',['run_obl.py','Trule_3_Full.obl']),
('49-pairs7',['run_classes.py']),('49-pairs7',['check_e7.py']),('49-pairs7',['control.py']),('49-pairs7',['run_obl.py','Pairs_1_Seven.obl']),
('50-fast',['run_fast.py']),('50-fast',['control.py']),('50-fast',['run_obl.py','Pairs_2_Seven.obl']),
('51-pairs16',['control.py']),('51-pairs16',['run_obl.py','Pairs_3_Seven.obl']),
('53-nocode',['nocode.py']),('53-nocode',['control.py']),('53-nocode',['run_obl.py','Pairs_4_Seven.obl']),
('54-main',['residues.py']),('54-main',['intlevel.py']),('54-main',['control.py']),('54-main',['run_obl.py','Main_1_Tests.obl']),
('55-orbits',['run_orbits.py']),('55-orbits',['control.py']),('55-orbits',['run_obl.py','Orbits_1_Check.obl']),
('56-dfs',['control.py']),('56-dfs',['run_obl.py','Dfs_1_Check.obl']),('57-common',['gen.py']),('57-common',['../56-dfs/run_obl.py','Common_1_Source.obl']),('57-common',['flips.py']),('58-dim4',['gen4.py']),('58-dim4',['../56-dfs/run_obl.py','Common_2_Dim4.obl']),('58-dim4',['flips.py']),('59-both',['gen5.py']),('59-both',['../56-dfs/run_obl.py','Common_3_Both.obl']),('59-both',['flips.py']),('60-repair',['gen6.py']),('60-repair',['../56-dfs/run_obl.py','Common_4_Repair.obl']),('60-repair',['flips.py']),('61-next',['gen7.py']),('61-next',['../56-dfs/run_obl.py','Common_5_Next.obl']),('61-next',['flips.py']),('62-shared',['gen8.py']),('62-shared',['../56-dfs/run_obl.py','Common_6_Shared.obl']),('62-shared',['flips.py']),('63-order',['gen9.py']),('63-order',['../56-dfs/run_obl.py','Common_7_Order.obl']),('63-order',['flips.py']),('64-phase',['gen10.py']),('64-phase',['../56-dfs/run_obl.py','Common_8_Phase.obl']),('64-phase',['flips.py']),('64-phase',['check_matrix.py']),('65-cycle',['gen11.py']),('65-cycle',['run_obl.py','Common_9_Cycle.obl']),('65-cycle',['check_indep.py']),('66-names',['gen12.py']),('66-names',['run_obl.py','Common_10_Names.obl']),('66-names',['check_indep.py']),('67-pairfold',['gen13.py']),('67-pairfold',['run_obl.py','Common_11_PairFold.obl']),('67-pairfold',['check_indep.py']),('67-pairfold',['check_zsum8.py']),('68-rounds',['gen14.py']),('68-rounds',['run_obl.py','Common_12_Rounds.obl']),('68-rounds',['check_indep.py']),('71-past',['gen15.py']),('71-past',['run_obl.py','Common_13_Past.obl']),('71-past',['check_indep.py']),('72-linked',['gen16.py']),('72-linked',['run_obl.py','Common_14_Linked.obl']),('72-linked',['check_indep.py']),('74-kept',['gen17.py']),('74-kept',['run_obl.py','Common_15_Kept.obl']),('74-kept',['check_indep.py']),('75-forced',['gen18.py']),('75-forced',['run_obl.py','Common_16_Forced.obl']),('75-forced',['check_indep.py']),('76-ring',['gen19.py']),('76-ring',['run_obl.py','Common_17_Ring.obl']),('76-ring',['check_indep.py']),('77-bend',['gen20.py']),('77-bend',['run_obl.py','Common_18_Bend.obl']),('77-bend',['check_indep.py']),('78-weigh',['gen21.py']),('78-weigh',['run_obl.py','Common_19_Weigh.obl']),('78-weigh',['check_indep.py']),('79-clocks',['gen22.py']),('79-clocks',['run_obl.py','Common_20_Clocks.obl']),('79-clocks',['check_indep.py']),('80-balance',['gen23.py']),('80-balance',['run_obl.py','Common_21_Balance.obl']),('80-balance',['check_indep.py']),('81-runs',['gen24.py']),('81-runs',['run_obl.py','Common_22_Runs.obl']),('81-runs',['check_indep.py']),('82-bill',['verify_bill.py','c14_circuit8.json','c25_circuit9.json']),('82-bill',['cut_check.py']),('82-bill',['gen25.py']),('82-bill',['run_obl.py','Common_23_Bill.obl'])]
if len(sys.argv)>1: J=[j for j in J if j[0] in sys.argv[1:]]
def go(j):
    d,a=j; t=time.time(); e=dict(os.environ,OPENBLAS_NUM_THREADS='1'); r=subprocess.run([sys.executable]+a,cwd=os.path.join(here,d),capture_output=True,text=True,env=e)
    open(os.path.join(here,d,a[-1]+'.new'),'w').write(r.stdout+r.stderr); return d,a[-1],r.returncode,time.time()-t,('FAILS ' in r.stdout)
# jobs of one folder run in order (a generator writes files its checks read); folders run in parallel
groups={}
for j in J: groups.setdefault(j[0],[]).append(j)
def run_group(js): return [go(j) for j in js]
with cf.ThreadPoolExecutor(os.cpu_count() or 3) as x: R=[r for g in x.map(run_group,list(groups.values())) for r in g]
for d,n,c,t,f in R: print('%-16s %-18s %s  %.0f s'%(d,n,'ok' if c==0 and not f else 'PROBLEM',t))
print('all ok:',all(c==0 and not f for *_,c,t,f in R))

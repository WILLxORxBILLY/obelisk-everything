import csv,sys,pathlib
a=list(csv.DictReader(open('Recovered.tsv'),delimiter='\t'))
for i in sys.argv[1:]:
 j,n=map(int,i.split(':'));x=a[j];print(j,x['member'],pathlib.Path(x['file']).read_text()[:n])

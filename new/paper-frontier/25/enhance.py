from pathlib import Path
s=Path('anchor.cpp').read_text().replace('int cols[5]={4,128,1024,32,1};','int cols[5]={4,128,1024,32,1};\n  int aux[10]={0,0,0,0,0,1024^32,1024^1,32^1,1024^32^1,128^4};').replace('D[5][28],T[5][28]','D[10][28],T[10][28]')
s=s.replace('return x^z[i][0][x&2047]^(z[i][j][x>>11]>>(11*j-11));','if(j<5)return x^z[i][0][x&2047]^(z[i][j][x>>11]>>(11*j-11));\n    return x^z[i][0][x&2047]^(((aux[j]^mul(x>>11))&(1<<i))<<11);')
s=s.replace('I goal2=pairkey(goal,j);','I goal2=j<5?pairkey(goal,j):rad[0]|(parity(aux[j]&rad[0])?rad[0]<<11:0);')
s=s.replace('    return true;\n  }\n  U word','''    for(U a:{x,sw}){
      I l=a==x?(x&2047):((a>>11)&2047);
      I h=a>>22,k=a>>33,v=a>>44;
      I args[]={h^k,h^v,k^v,h^k^v,I(a)^I(a>>11)};
      for(int j=5;j<10;j++){
        I q=l|((args[j-5]&2047)<<11);
        if(p+(pre?T[j][r]:D[j][r])[q]>limit)return false;
      }
    }
    return true;
  }
  U word''').replace('j<5;j++)back','j<10;j++)back')
# x=sw can happen. Always use explicit permutation choice.
s=s.replace('for(U a:{x,sw}){','for(bool swapped:{false,true}){\n      U a=swapped?sw:x;').replace('I l=a==x?', 'I l=!swapped?')
print(s.rstrip())

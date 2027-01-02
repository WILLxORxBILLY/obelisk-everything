// Bytes from frames.py. The second argument's central bit never enters kappa.
#include <cstdio>
#include <cstdlib>
#include <vector>
using byte = unsigned char;
int main(int argc, char** argv) {
    if (argc!=2) return 2;
    const int n=std::atoi(argv[1]);
    if (n!=8 && n!=16) return 2;
    std::vector<byte> input(256+65536+n*512*256);
    if (std::fread(input.data(),1,input.size(),stdin)!=input.size()) return 2;
    const auto d=input.data(), e=d+256, table=e+65536;
    auto row=[&](int r,int g){ return table+256*(512*r+g); };
    for (int r=0;r<n;r++) for (int g=0;g<512;g++) for (int h=0;h<512;h++) {
        int a=g&255,b=h&255;
        int gh=g^h^(256*e[256*a+b]);
        auto f=row(r,g), u=row(r^d[a],h), v=row(r,gh);
        for (int k=0;k<256;k++)
            if ((u[k]-v[k]+f[b^k]-f[b]-2*e[k*256+(a&b)])%4) return 1;
    }
    std::printf("All %lld boundary equations hold (k sign immaterial).\n",1LL*n*512*512*512);
}

// Search complete truth-table networks for the 5-to-1 end of the Life rule.
// Two popcounts of 3 low/high column bits give L K H C (low then high). A = center.
#include <cstdio>
#include <cmath>
#include <cstdint>
#include <algorithm>
#include <vector>
#include <array>
using U=uint32_t;
struct lut{U s[8];
 lut(U a,U b,U c,U mask){
    for(int t=0;t<8;t++)s[t]=mask&(t&4?a:~a)&(t&2?b:~b)&(t&1?c:~c);
 }
 U calc(int f) const{U r=0;for(int t=0;t<8;t++)if((f>>t)&1)r|=s[t];return r;}
 int check(U out) const{int f=0;for(int t=0;t<8;t++)if(s[t]&out){
     if(s[t]&~out)return -1;
     f|=1<<t;
 }return f;}
};
bool full(int x){
  return (x&15)!=((x>>4)&15) && (x&51)!=((x>>2)&51) && (x&85)!=((x>>1)&85);
}
int main(){
   U truth=0,mask=0,vars[5]={};
   for(int i=0;i<512;i++){
      int l=0,h=0,t=0;
      for(int j=0;j<3;j++){int r=__builtin_popcount(i>>(j*3)&7);l+=r&1;h+=r>>1;t+=r;}
      int a=i>>4&1;
      int idx=l+4*h+16*a;
      U bit=1u<<idx;
      mask|=bit;if(t==3||(t==4&&a))truth|=bit;
      for(int j=0;j<5;j++)if(idx>>j&1)vars[j]|=bit;
   }
   int n=0,m=0;
   for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++){
       lut a(vars[i],vars[j],vars[k],mask);
       for(int u=0;u<5;u++)for(int v=u+1;v<5;v++){
         for(int x=0;x<5;x++)for(int y=x+1;y<5;y++){
           int left=(1<<i)|(1<<j)|(1<<k)|(1<<u)|(1<<v);
           if((left|(1<<x)|(1<<y))!=31)continue;
           for(int f=0;f<128;f++)if(full(f)){
              U b=a.calc(f);
              lut mid(b,vars[u],vars[v],mask);
              if(left==31&&mid.check(truth)>=0){m++;continue;}
              for(int g=0;g<128;g++)if(full(g)){
                 U c=mid.calc(g);
                 lut last(c,vars[x],vars[y],mask);
                 int h=last.check(truth);
                 if(h>=0){
                    printf("%d%d%d %02x %d%d %02x %d%d %02x\n",i,j,k,f,u,v,g,x,y,h);
                    n++;
                 }
              }
           }
         }
       }
   }
   fprintf(stderr,"512 neighborhoods, %d states. 2-gate %d, 3-gate %d\n",__builtin_popcount(mask),m,n);
}
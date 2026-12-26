// Reuse the four board sizes, input generator and offsets of base/life.cpp.
#define LIFE_ONLY_HELPERS
#include "bench_max.cpp"

struct Shape{
    int w,h,g;
    B* (*fn)(B*,B*,int,int,int);
};
template<int Width>
static B* solve(B* a,B* b,int h,int g,int d) {
    if(d==0)return zl::evolve<Width>(a,b,g,h);
    Step ref=baseline;
    for(int i=0;i<g;i++){
        if(d<0)ref(a,b,Width,h);
        else return nullptr;
        std::swap(a,b);
    }
    return a;
}
static U sig(const B* p,int len){
    U x=14695981039346656037ull;
    for(int i=0;i<len;i+=8){U v;std::memcpy(&v,p+i,8);x=(x^v)*1099511628211ull;}
    return x;
}
int main(int argc,char**argv){
    if(argc!=6||!zl::supported()||!zenlife::supported())return 1;
    int cpu=int(parse(argv[1],0,63)),rounds=int(parse(argv[2],1,96)),seed=int(parse(argv[3],1,2000000000)),mode=int(parse(argv[4],0,1));
    if(!init(cpu))return 2;
    FILE* f=std::fopen(argv[5],"wbx");if(!f)return 3;
    std::fprintf(f,"cpu,seed,round,delta,w,h,g,method,position,ticks,hz,rate,digest\n");
    constexpr int cap=16<<20;
    B* a=(B*)VirtualAlloc(nullptr,4*cap+131072,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!a)return 4;
    B* source=a+2*cap+131072,*expected=source+cap;
    std::mt19937 rng(seed),data(0x8745);
    for(int i=0;i<cap;i+=4){std::uint32_t x=data();std::memcpy(source+i,&x,4);}
    struct Task{Shape s;int d;};
    std::vector<Task> tasks;
    for(int d:{0,64,512,2048})for(auto z:std::array<Shape,4>{{
        {1024,64,512,solve<1024>},{4096,512,32,solve<4096>},
        {8192,4096,4,solve<8192>},{16384,8192,2,solve<16384>}}}){if(mode==1&&z.w<16384)continue;if(mode==1)z.g=4;tasks.push_back({z,d});}
    std::vector<int> order={-1,0};
    int verified=0;
    for(int r=0;r<rounds;r++){
        if(r%int(order.size())==0)std::shuffle(order.begin(),order.end(),rng);
        std::shuffle(tasks.begin(),tasks.end(),rng);
        for(auto t:tasks){
            auto s=t.s;
            B* b=a+cap+65536+t.d;
            const int n=s.w/8*s.h;
            U signature=0;
            for(int j=0;j<int(order.size());j++){
                int m=order[(j+r)%order.size()];
                std::memcpy(a,source,n);if(!s.fn(a,b,s.h,mode==1?4:2,m))return 5;
                std::memcpy(a,source,n);_mm_mfence();I start=clockq();
                B* out=s.fn(a,b,s.h,s.g,m);_mm_mfence();I dt=clockq()-start;
                if(out!=a||dt<=0)return 6;
                if(j==0){std::memcpy(expected,a,n);signature=sig(a,n);}
                else if(std::memcmp(expected,a,n)!=0)return 7;
                double rate=double(s.w)*s.h*s.g*freq/1e9/dt;
                std::fprintf(f,"%d,%d,%d,%d,%d,%d,%d,%d,%d,%lld,%lld,%.8f,%016llx\n",
                    cpu,seed,r,t.d,s.w,s.h,s.g,m,j,(long long)dt,(long long)freq,rate,(unsigned long long)signature);
                verified++;
            }
        }
        std::fflush(f);
    }
    std::printf("OK, CPU %d, %d full boards\n",cpu,verified);
    VirtualFree(a,0,MEM_RELEASE);
    return std::fclose(f)!=0;
}

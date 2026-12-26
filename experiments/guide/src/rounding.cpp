// Compare different orders of the same positive sum. Every exact result fits a double.
#include <cstddef>
#include <cstdio>
#include <vector>
#include <algorithm>
#include "zen4_kernels.hpp"
using std::size_t;
using K=double(*)(const double*,size_t);
#define D(name) extern "C" double name(const double*,size_t);
#include "auto_doubles.inc"
#undef D
struct Method {const char* label; K f;};
const Method methods[]={
#define D(name) {#name,name},
#include "auto_doubles.inc"
#undef D
    {"api_ymm",z4guide::detail::sq256},{"api_zmm",z4guide::detail::sq512}};
int main(){
    if(!z4guide::supported()){std::fprintf(stderr,"Unsupported CPU\n");return 1;}
    std::vector<double> x(4097,1.0);
    x.front()=134217728.0;
    const double exact=18014398509481984.0+4096.0;
    std::puts("method,large_first,large_last,exact,err_first,err_last");
    for(auto m:methods){
        double a=m.f(x.data(),x.size());
        std::reverse(x.begin(),x.end());
        double b=m.f(x.data(),x.size());
        std::reverse(x.begin(),x.end());
        std::printf("%s,%.0f,%.0f,%.0f,%.0f,%.0f\n",m.label,a,b,exact,a-exact,b-exact);
    }
}

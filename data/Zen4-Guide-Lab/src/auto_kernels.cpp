// Ordinary C++ loops. Each object is compiled for one width preference.
// Non-default floating-point options are confined to named 'fast' objects.
#include <cstddef>
#include <cstdint>
using B=unsigned char;
using U=std::uint64_t;
using std::size_t;
#define JOIN1(a,b) a##b
#define JOIN(a,b) JOIN1(a,b)
#define K(name) extern "C" __attribute__((noinline,aligned(64))) name
#ifndef RELAXED
K(U) JOIN(ID,_pop64)(const B* src,const B*,size_t bytes,size_t){
    const auto* x=reinterpret_cast<const U*>(src);
    U s=0;
    for(size_t i=0;i<bytes/8;i++)s+=__builtin_popcountll(x[i]);
    return s;
}
K(U) JOIN(ID,_bytesum)(const B* x,const B*,size_t bytes,size_t){
    U s=0;
    for(size_t i=0;i<bytes;i++)s+=x[i];
    return s;
}
#endif
K(double) JOIN(ID,_double)(const double*x,size_t n){
    double s=0;
    for(size_t i=0;i<n;i++)s+=x[i]*x[i];
    return s;
}
K(U) JOIN(ID,_squares)(const B* x,const B*,size_t bytes,size_t){
    return static_cast<U>(JOIN(ID,_double)(reinterpret_cast<const double*>(x),bytes/8));
}

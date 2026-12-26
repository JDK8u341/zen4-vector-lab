// C++17 example. Four generations move this glider across both toroidal seams.
#include <algorithm>
#include <cstdio>
#include <vector>
#include "zen4_life_max.hpp"
using namespace zen4_life_max;
constexpr int w=4096,h=512;
void glider(byte* p,int dx,int dy) {
    const int xy[][2]={{1,0},{2,1},{0,2},{1,2},{2,2}};
    for(auto& cell:xy) {
        int x=(w+cell[0]+dx)%w;
        int y=(h+cell[1]+dy)%h;
        p[y*(w/8)+x/8]|=byte(1u<<(x&7));
    }
}
int main() {
    if(!supported())return 2;
    std::vector<byte> a(w/8*h),b(a.size()),expected(a.size());
    glider(a.data(),-2,-2);
    glider(expected.data(),-1,-1);
    // One generation preserves the source.
    if(!step<w>(a.data(),b.data(),h))return 3;
    // The other three use both buffers. The return value is the current board.
    byte* result=evolve<w>(b.data(),a.data(),3,h);
    if(result!=a.data() || !std::equal(expected.begin(),expected.end(),result))return 4;
    std::puts("Toroidal glider OK.");
}

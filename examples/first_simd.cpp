// Compile as C++17 on x86-64 with GCC or Clang. No global AVX flags.
#include "../include/zen4_bytes.hpp"
#include "../include/zen4_kernels.hpp"
#include "../include/zen4_sum_sample.hpp"
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>

int main() {
    using byte = std::uint8_t;
    // 0b00000000, 0b00000001, 0b00000011, 0b11111111.
    // 4099 leaves three elements after a full 4096-byte block.
    constexpr std::array<byte, 4> pattern{0, 1, 3, 255};
    std::vector<byte> input(4099), output(input.size());
    for (std::size_t i = 0; i < input.size(); ++i) input[i] = pattern[i % 4];

    std::uint64_t reference_sum = 0;
    for (byte v : input) reference_sum += v;
    const auto* p = input.data();
    const auto n = input.size();
    for (auto width : {z4guide::width::ymm, z4guide::width::zmm}) {
        if (z4guide::sum_bytes(p, n, width) != reference_sum) return 1;
    }
    std::printf("sum of byte values = %llu\n", static_cast<unsigned long long>(reference_sum));

    for (auto mode : {zen4::mode::ymm, zen4::mode::zmm, zen4::mode::split_load}) {
        zen4::count_bytes(p, output.data(), n, mode);
        for (std::size_t i = 0; i < n; ++i) {
            unsigned count = 0;
            for (unsigned v = input[i]; v; v >>= 1) count += v & 1;
            if (output[i] != count) return 2;
        }
    }
    std::printf("ones per byte = %u %u %u %u ...\n", unsigned(output[0]),
                unsigned(output[1]), unsigned(output[2]), unsigned(output[3]));
    std::printf("AVX-512 byte popcount path available = %s\n", zen4::available() ? "yes" : "no");

    // The two sums cover [0, n-512) and indices 512,576,640,... < n.
    // Vary the data so that a wrong origin cannot pass just by periodicity.
    for (std::size_t i = 0; i < n; ++i) input[i] = byte((i * 13 + i / 17) % 251);
    for (std::size_t len = 0; len <= n; ++len) {
        const auto reference = zen4_stream::scalar(p, len);
        for (auto fn : {zen4_stream::direct, zen4_stream::shifted,
                        zen4_stream::fused256, zen4_stream::fused512}) {
            if (!(fn(p, len) == reference)) return 3;
        }
    }
    std::puts("PASS: all checks, including tails and short inputs");
}

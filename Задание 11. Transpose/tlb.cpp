#include <string>
#include <sched.h>
#include <sys/mman.h>
#include <unistd.h>

#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

struct alignas(64) Node {
    uint32_t next;
    uint32_t pad[15];
};
static_assert(sizeof(Node) == 64, "Node must be 64 bytes");

static uint64_t rng_state = 88172645463325252ULL;
static inline uint64_t rng_next() {
    rng_state ^= rng_state << 13;
    rng_state ^= rng_state >> 7;
    rng_state ^= rng_state << 17;
    return rng_state;
}

static inline double now_sec() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}

static long read_kb_field(const char* path, const char* prefix) {
    FILE* f = std::fopen(path, "r");
    if (!f) return -1;
    char line[256];
    long val = -1;
    size_t len = std::strlen(prefix);
    while (std::fgets(line, sizeof(line), f)) {
        if (std::strncmp(line, prefix, len) == 0) {
            std::sscanf(line + len, "%ld", &val);
            break;
        }
    }
    std::fclose(f);
    return val;
}

__attribute__((noinline))
uint32_t chase(const Node* nodes, uint32_t start, size_t steps) {
    uint32_t idx = start;
    for (size_t k = 0; k < steps; ++k) {
        idx = nodes[idx].next;
    }
    return idx;
}

int main(int argc, char** argv) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(0, &set);
    sched_setaffinity(0, sizeof(set), &set);

    size_t mb = (argc > 1) ? std::stoull(argv[1]) : 1024ULL;
    const char* mode = (argc > 2) ? argv[2] : "4k";
    bool huge = (std::strcmp(mode, "2m") == 0);

    size_t bytes = mb * 1024ULL * 1024ULL;
    size_t n = bytes / sizeof(Node);

    // Reserve extra 2 MB to guarantee 2 MB alignment for Transparent Huge Pages
    constexpr size_t ALIGN = 2ULL * 1024ULL * 1024ULL;
    size_t raw_size = bytes + ALIGN;
    void* raw = mmap(nullptr, raw_size, PROT_READ | PROT_WRITE,
                     MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (raw == MAP_FAILED) {
        std::perror("mmap");
        return 1;
    }

    uintptr_t addr = reinterpret_cast<uintptr_t>(raw);
    uintptr_t aligned_addr = (addr + ALIGN - 1) & ~(ALIGN - 1);
    Node* nodes = reinterpret_cast<Node*>(aligned_addr);

    int adv = huge ? MADV_HUGEPAGE : MADV_NOHUGEPAGE;
    if (madvise(nodes, bytes, adv) != 0) {
        std::perror("madvise");
    }

    // Build single random cyclic permutation (Sattolo) in-place over 64-byte nodes
    rng_state = 88172645463325252ULL ^ bytes;
    for (size_t i = 0; i < n; ++i) nodes[i].next = static_cast<uint32_t>(i);
    for (size_t i = n - 1; i > 0; --i) {
        size_t j = static_cast<size_t>(rng_next() % i);
        uint32_t t = nodes[i].next;
        nodes[i].next = nodes[j].next;
        nodes[j].next = t;
    }

    // Check AnonHugePages while the array is allocated and faulted in
    long proc_huge_kb = read_kb_field("/proc/self/smaps_rollup", "AnonHugePages:");
    long sys_huge_kb  = read_kb_field("/proc/meminfo", "AnonHugePages:");

    volatile uint32_t sink = 0;
    uint32_t idx = chase(nodes, 0, 200000ULL);
    sink ^= idx;

    size_t steps = (mb >= 256) ? 4000000ULL : 6000000ULL;
    double best = 1e30;
    for (int r = 0; r < 3; ++r) {
        double t0 = now_sec();
        idx = chase(nodes, idx, steps);
        double dt = now_sec() - t0;
        sink ^= idx;
        if (dt < best) best = dt;
    }

    double ns = best * 1e9 / static_cast<double>(steps);
    double cyc = ns * 3.96;
    std::printf("%zu,%s,%.3f,%.2f,%ld,%ld\n",
                mb, mode, ns, cyc, proc_huge_kb, sys_huge_kb);

    munmap(raw, raw_size);
    return 0;
}

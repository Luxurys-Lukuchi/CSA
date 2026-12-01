#include <cstddef>
#include <cstdint>

// --- 1. 8 target functions (noinline) ---
__attribute__((noinline)) int32_t f0(int32_t x) { return x + 1; }
__attribute__((noinline)) int32_t f1(int32_t x) { return x * 3; }
__attribute__((noinline)) int32_t f2(int32_t x) { return x ^ 0x55; }
__attribute__((noinline)) int32_t f3(int32_t x) { return x - 7; }
__attribute__((noinline)) int32_t f4(int32_t x) { return (x << 1) + 5; }
__attribute__((noinline)) int32_t f5(int32_t x) { return x ^ 0x33; }
__attribute__((noinline)) int32_t f6(int32_t x) { return x + 13; }
__attribute__((noinline)) int32_t f7(int32_t x) { return x * 5 - 3; }

using OpFn = int32_t (*)(int32_t);
static OpFn const fn_table[8] = { f0, f1, f2, f3, f4, f5, f6, f7 };

__attribute__((noinline))
int64_t run_table(const uint8_t* ops, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        acc += fn_table[ops[i]](static_cast<int32_t>(i));
    }
    return acc;
}

__attribute__((noinline))
int64_t run_switch(const uint8_t* ops, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t x = static_cast<int32_t>(i);
        switch (ops[i]) {
            case 0: acc += f0(x); break;
            case 1: acc += f1(x); break;
            case 2: acc += f2(x); break;
            case 3: acc += f3(x); break;
            case 4: acc += f4(x); break;
            case 5: acc += f5(x); break;
            case 6: acc += f6(x); break;
            default: acc += f7(x); break;
        }
    }
    return acc;
}

__attribute__((noinline))
int64_t run_direct_noinline(size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        acc += f2(static_cast<int32_t>(i));
    }
    return acc;
}

static inline int32_t f2_inline(int32_t x) { return x ^ 0x55; }

__attribute__((noinline))
int64_t run_direct_inline(size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        acc += f2_inline(static_cast<int32_t>(i));
    }
    return acc;
}

// --- 2. C++ virtual vs final vs CRTP ---
struct Base {
    virtual int32_t apply(int32_t x) const = 0;
    virtual ~Base() = default;
};

struct OpA : Base {
    int32_t apply(int32_t x) const override { return x ^ 0x55; }
};

struct OpB : Base {
    int32_t apply(int32_t x) const override { return x * 3 + 1; }
};

struct OpFinal final : Base {
    int32_t apply(int32_t x) const final { return x ^ 0x55; }
};

template <class Derived>
struct CrtpBase {
    int32_t apply(int32_t x) const {
        return static_cast<const Derived*>(this)->apply_impl(x);
    }
};

struct CrtpA : CrtpBase<CrtpA> {
    int32_t apply_impl(int32_t x) const { return x ^ 0x55; }
};

__attribute__((noinline))
int64_t run_virtual_poly(const Base* const* objs, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        acc += objs[i]->apply(static_cast<int32_t>(i));
    }
    return acc;
}

__attribute__((noinline))
int64_t run_final_direct(const OpFinal* obj, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        acc += obj->apply(static_cast<int32_t>(i));
    }
    return acc;
}

__attribute__((noinline))
int64_t run_crtp(const CrtpA& obj, size_t n) {
    int64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        acc += obj.apply(static_cast<int32_t>(i));
    }
    return acc;
}

// --- 3. Cold error handler + hot loop for layout/alignment check ---
static volatile int64_t err_sink = 0;

__attribute__((cold, noinline))
void handle_rare_error(int32_t code) {
    err_sink += code * 17 + 3;
}

__attribute__((noinline))
int64_t hot_process_with_cold(const int32_t* a, size_t n) {
    int64_t s = 0;
    for (size_t i = 0; i < n; ++i) {
        int32_t v = a[i];
        if (__builtin_expect(v < 0, 0)) {
            handle_rare_error(v);
            continue;
        }
        s += v * 3 + 1;
    }
    return s;
}

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#else
#include <time.h>
#endif

#include "vec.h"
#include "list.h"
#include "hmap.h"

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static double now_sec(void) {
#ifdef _WIN32
    static LARGE_INTEGER freq = {0};
    LARGE_INTEGER cnt;
    if (freq.QuadPart == 0) QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&cnt);
    return (double)cnt.QuadPart / (double)freq.QuadPart;
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
#endif
}

static uint64_t rng_state = 0x9e3779b97f4a7c15ULL;
static inline uint64_t rng_next(void) {
    uint64_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

__attribute__((noinline))
static int64_t sum_vec(const vec *v) {
    int64_t s = 0;
    const int *d = v->data;
    size_t n = v->size;
    for (size_t i = 0; i < n; ++i) {
        s += d[i];
    }
    return s;
}

__attribute__((noinline))
static int64_t sum_list(const list *l) {
    int64_t s = 0;
    for (const node *cur = l->head; cur; cur = cur->next) {
        s += cur->value;
    }
    return s;
}

static void shuffle_list_nodes(list *l) {
    size_t n = l->size;
    if (n < 2) return;
    node **arr = (node **)malloc(n * sizeof(node *));
    size_t i = 0;
    for (node *cur = l->head; cur; cur = cur->next) arr[i++] = cur;
    for (size_t k = n - 1; k > 0; --k) {
        size_t j = (size_t)(rng_next() % (k + 1));
        node *t = arr[k]; arr[k] = arr[j]; arr[j] = t;
    }
    for (size_t k = 0; k + 1 < n; ++k) arr[k]->next = arr[k + 1];
    arr[n - 1]->next = NULL;
    l->head = arr[0];
    free(arr);
}

static void bench_vec_vs_list(void) {
    FILE *f = fopen("vec_list.csv", "w");
    fprintf(f, "bench,structure,n,time_ms,ns_per_elem\n");
    printf("=== 1. ????? 10^6 ?????????: vec vs list ===\n");

    const size_t N = 1000000;
    vec v;
    vec_init(&v);
    list l;
    list_init(&l);

    for (size_t i = 0; i < N; ++i) {
        int val = (int)((i * 2654435761u) & 1023u);
        vec_push(&v, val);
        list_push_front(&l, val);
    }

    volatile int64_t sink = 0;
    /* ????? vec */
    sink ^= sum_vec(&v);
    double best_vec = 1e30;
    for (int r = 0; r < 11; ++r) {
        double t0 = now_sec();
        int64_t s = sum_vec(&v);
        double dt = now_sec() - t0;
        sink ^= s;
        if (dt < best_vec) best_vec = dt;
    }

    /* ????? list (???????????????? ????????? ?????) */
    sink ^= sum_list(&l);
    double best_list_seq = 1e30;
    for (int r = 0; r < 11; ++r) {
        double t0 = now_sec();
        int64_t s = sum_list(&l);
        double dt = now_sec() - t0;
        sink ^= s;
        if (dt < best_list_seq) best_list_seq = dt;
    }

    /* ????? list (????????????????? / ???????????? ???? ? ????) */
    shuffle_list_nodes(&l);
    sink ^= sum_list(&l);
    double best_list_shuf = 1e30;
    for (int r = 0; r < 7; ++r) {
        double t0 = now_sec();
        int64_t s = sum_list(&l);
        double dt = now_sec() - t0;
        sink ^= s;
        if (dt < best_list_shuf) best_list_shuf = dt;
    }

    printf("sum  vec           N=%zu: %7.3f ms (%.2f ns/elem)\n", N, best_vec * 1e3, best_vec * 1e9 / (double)N);
    printf("sum  list_seq      N=%zu: %7.3f ms (%.2f ns/elem)  [%.2fx slower]\n",
           N, best_list_seq * 1e3, best_list_seq * 1e9 / (double)N, best_list_seq / best_vec);
    printf("sum  list_shuffled N=%zu: %7.3f ms (%.2f ns/elem)  [%.2fx slower]\n",
           N, best_list_shuf * 1e3, best_list_shuf * 1e9 / (double)N, best_list_shuf / best_vec);

    fprintf(f, "sum,vec,%zu,%.4f,%.3f\n", N, best_vec * 1e3, best_vec * 1e9 / (double)N);
    fprintf(f, "sum,list_seq,%zu,%.4f,%.3f\n", N, best_list_seq * 1e3, best_list_seq * 1e9 / (double)N);
    fprintf(f, "sum,list_shuffled,%zu,%.4f,%.3f\n", N, best_list_shuf * 1e3, best_list_shuf * 1e9 / (double)N);

    vec_free(&v);
    list_free(&l);

    printf("\n=== 2. ??????? ? ??????: vec_push_front vs list_push_front ===\n");
    const size_t ns[] = {1000, 2000, 5000, 10000, 20000, 50000, 100000};
    const size_t cnt = sizeof(ns) / sizeof(ns[0]);
    for (size_t idx = 0; idx < cnt; ++idx) {
        size_t n = ns[idx];
        int reps = (n <= 10000) ? 5 : 3;
        double best_vf = 1e30, best_lf = 1e30;

        for (int r = 0; r < reps; ++r) {
            vec tv;
            vec_init(&tv);
            double t0 = now_sec();
            for (size_t i = 0; i < n; ++i) vec_push_front(&tv, (int)i);
            double dt = now_sec() - t0;
            sink ^= tv.data[0];
            vec_free(&tv);
            if (dt < best_vf) best_vf = dt;
        }
        for (int r = 0; r < reps; ++r) {
            list tl;
            list_init(&tl);
            double t0 = now_sec();
            for (size_t i = 0; i < n; ++i) list_push_front(&tl, (int)i);
            double dt = now_sec() - t0;
            sink ^= tl.head->value;
            list_free(&tl);
            if (dt < best_lf) best_lf = dt;
        }

        printf("push_front N=%6zu: vec=%8.3f ms, list=%7.3f ms  [list %.1fx faster]\n",
               n, best_vf * 1e3, best_lf * 1e3, best_vf / best_lf);
        fprintf(f, "push_front,vec,%zu,%.4f,%.3f\n", n, best_vf * 1e3, best_vf * 1e9 / (double)n);
        fprintf(f, "push_front,list,%zu,%.4f,%.3f\n", n, best_lf * 1e3, best_lf * 1e9 / (double)n);
    }

    /* ?????????????: 10^6 ??????? list_push_front vs vec_push (? ?????) */
    double best_vb = 1e30, best_lf1m = 1e30;
    for (int r = 0; r < 3; ++r) {
        vec tv; vec_init(&tv);
        double t0 = now_sec();
        for (size_t i = 0; i < N; ++i) vec_push(&tv, (int)i);
        double dt = now_sec() - t0;
        sink ^= tv.data[N - 1];
        vec_free(&tv);
        if (dt < best_vb) best_vb = dt;
    }
    for (int r = 0; r < 3; ++r) {
        list tl; list_init(&tl);
        double t0 = now_sec();
        for (size_t i = 0; i < N; ++i) list_push_front(&tl, (int)i);
        double dt = now_sec() - t0;
        sink ^= tl.head->value;
        list_free(&tl);
        if (dt < best_lf1m) best_lf1m = dt;
    }
    printf("push_back  vec  N=1000000: %7.3f ms (%.2f ns/op)\n", best_vb * 1e3, best_vb * 1e9 / (double)N);
    printf("push_front list N=1000000: %7.3f ms (%.2f ns/op)\n", best_lf1m * 1e3, best_lf1m * 1e9 / (double)N);
    fprintf(f, "push_back,vec,%zu,%.4f,%.3f\n", N, best_vb * 1e3, best_vb * 1e9 / (double)N);
    fprintf(f, "push_front,list,%zu,%.4f,%.3f\n", N, best_lf1m * 1e3, best_lf1m * 1e9 / (double)N);

    fclose(f);
}

static void bench_hmap(void) {
    const size_t N = 100000;
    uint64_t *keys = (uint64_t *)malloc(N * sizeof(uint64_t));
    uint64_t *qhit = (uint64_t *)malloc(N * sizeof(uint64_t));
    uint64_t *qmiss = (uint64_t *)malloc(N * sizeof(uint64_t));

    for (size_t i = 0; i < N; ++i) {
        keys[i] = (uint64_t)i * 2654435761ULL + 17ULL;
        qhit[i] = keys[i];
        qmiss[i] = (uint64_t)(i + N) * 2654435761ULL + 17ULL;
    }
    /* ?????????? ??????? ??????, ????? ????????? ??????????????? */
    for (size_t k = N - 1; k > 0; --k) {
        size_t j = (size_t)(rng_next() % (k + 1));
        uint64_t t = qhit[k]; qhit[k] = qhit[j]; qhit[j] = t;
    }

    const struct {
        const char *label;
        size_t nbuckets;
        int auto_rehash;
    } configs[] = {
        {"fixed_16384",  16384,  0},
        {"fixed_32768",  32768,  0},
        {"fixed_65536",  65536,  0},
        {"fixed_111111", 111111, 0},
        {"fixed_131072", 131072, 0},
        {"fixed_262144", 262144, 0},
        {"fixed_524288", 524288, 0},
        {"auto_0.7",     16,     1}
    };

    FILE *f = fopen("hmap_bench.csv", "w");
    fprintf(f, "mode,nbuckets_final,load_factor,put_ms,get_hit_ms,get_miss_ms,collisions,non_empty,avg_chain,max_chain,rehashes\n");
    printf("\n=== 3. ???-??????? ?? 100 000 ?????? ??? ?????? nbuckets ===\n");
    printf("%-13s %8s %6s %8s %8s %8s %10s %9s %5s %4s\n",
           "mode", "buckets", "alpha", "put_ms", "hit_ms", "miss_ms", "collisions", "avg_chain", "max", "reh");

    volatile int64_t sink = 0;
    size_t ncfg = sizeof(configs) / sizeof(configs[0]);
    for (size_t c = 0; c < ncfg; ++c) {
        double best_put = 1e30, best_hit = 1e30, best_miss = 1e30;
        hmap_stats_t st = {0};

        for (int r = 0; r < 5; ++r) {
            hmap *m = hmap_new_ex(configs[c].nbuckets, configs[c].auto_rehash);

            double t0 = now_sec();
            for (size_t i = 0; i < N; ++i) {
                hmap_put(m, keys[i], (int)i);
            }
            double dt_put = now_sec() - t0;

            int val = 0;
            int64_t acc = 0;
            double t1 = now_sec();
            for (size_t i = 0; i < N; ++i) {
                if (hmap_get(m, qhit[i], &val) == 0) acc += val;
            }
            double dt_hit = now_sec() - t1;

            int64_t miss_cnt = 0;
            double t2 = now_sec();
            for (size_t i = 0; i < N; ++i) {
                if (hmap_get(m, qmiss[i], &val) != 0) miss_cnt++;
            }
            double dt_miss = now_sec() - t2;

            sink ^= acc ^ miss_cnt;
            if (r == 0) hmap_stats(m, &st);
            hmap_free(m);

            if (dt_put  < best_put)  best_put  = dt_put;
            if (dt_hit  < best_hit)  best_hit  = dt_hit;
            if (dt_miss < best_miss) best_miss = dt_miss;
        }

        double alpha = (double)st.size / (double)st.nbuckets;
        double avg_chain = (double)st.size / (double)st.non_empty_buckets;
        printf("%-13s %8zu %6.2f %8.3f %8.3f %8.3f %10zu %9.2f %5zu %4zu\n",
               configs[c].label, st.nbuckets, alpha,
               best_put * 1e3, best_hit * 1e3, best_miss * 1e3,
               st.collisions, avg_chain, st.max_chain, st.rehashes);
        fprintf(f, "%s,%zu,%.4f,%.4f,%.4f,%.4f,%zu,%zu,%.4f,%zu,%zu\n",
                configs[c].label, st.nbuckets, alpha,
                best_put * 1e3, best_hit * 1e3, best_miss * 1e3,
                st.collisions, st.non_empty_buckets, avg_chain, st.max_chain, st.rehashes);
    }

    fclose(f);
    free(keys);
    free(qhit);
    free(qmiss);
}

int main(void) {
#ifdef _WIN32
    SetThreadAffinityMask(GetCurrentThread(), 1ULL);
#endif
    bench_vec_vs_list();
    bench_hmap();
    return 0;
}

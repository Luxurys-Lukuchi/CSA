#include "vec.h"
#include "list.h"
#include "ring.h"
#include "hmap.h"

#include <assert.h>
#include <stdio.h>
#include <stdint.h>

static void test_vec(void) {
    vec v;
    int x = 0;
    vec_init(&v);

    /* ?????? ?????? */
    assert(v.size == 0 && v.capacity == 0);
    assert(vec_pop(&v, &x) == -1);
    assert(vec_get(&v, 0, &x) == -1);

    /* ???? ??????? */
    assert(vec_push(&v, 42) == 0);
    assert(v.size == 1 && v.capacity >= 1);
    assert(vec_get(&v, 0, &x) == 0 && x == 42);
    assert(vec_get(&v, 1, &x) == -1);
    assert(vec_pop(&v, &x) == 0 && x == 42);
    assert(v.size == 0);

    /* ???? ????? ? ????? ????????? */
    size_t prev_cap = v.capacity;
    int doublings = 0;
    for (int i = 0; i < 50000; ++i) {
        assert(vec_push(&v, i * 3 - 7) == 0);
        if (v.capacity != prev_cap) {
            assert(v.capacity == prev_cap * 2);
            prev_cap = v.capacity;
            doublings++;
        }
    }
    assert(doublings >= 12);
    assert(v.size == 50000);
    for (size_t i = 0; i < v.size; ++i) {
        assert(vec_get(&v, i, &x) == 0 && x == (int)i * 3 - 7);
    }
    assert(vec_get(&v, v.size, &x) == -1);

    /* ???????? pop ? ???????? ??????? */
    for (int i = 49999; i >= 0; --i) {
        assert(vec_pop(&v, &x) == 0 && x == i * 3 - 7);
    }
    assert(vec_pop(&v, &x) == -1);

    /* ????????? ???????????? ????????? */
    vec_free(&v);
    vec_free(&v);
    printf("[OK] vec (doublings=%d)\n", doublings);
}

static void test_list(void) {
    list l;
    int x = 0;
    list_init(&l);

    /* ?????? ?????? ? ???????? ??????? */
    assert(list_pop_front(&l, &x) == -1);
    list_reverse(&l);
    assert(l.head == NULL && l.size == 0);

    /* ???? ??????? + ???????? */
    assert(list_push_front(&l, 99) == 0);
    list_reverse(&l);
    assert(l.size == 1 && l.head->value == 99);
    assert(list_pop_front(&l, &x) == 0 && x == 99);
    assert(l.size == 0 && l.head == NULL);

    /* ????? ????????? + ???????? ??? ????? ?????? */
    const int N = 20000;
    for (int i = 0; i < N; ++i) {
        assert(list_push_front(&l, i) == 0);
    }
    /* ?????? ? ?????? N-1, ? ?????? 0 */
    node *old_head = l.head;
    list_reverse(&l);
    /* ????? ????????? ? ?????? 0, ? ?????? old_head (N-1) */
    assert(l.size == (size_t)N);
    for (int i = 0; i < N; ++i) {
        if (i == N - 1) {
            assert(l.head == old_head);
        }
        assert(list_pop_front(&l, &x) == 0 && x == i);
    }
    assert(list_pop_front(&l, &x) == -1);

    /* ???????? list_free ?? ???????? ?????? */
    for (int i = 0; i < 1000; ++i) {
        assert(list_push_front(&l, i) == 0);
    }
    list_free(&l);
    assert(l.head == NULL && l.size == 0);
    printf("[OK] list + list_reverse (N=%d)\n", N);
}

static void test_ring(void) {
    ring q;
    int x = 0;

    /* ???????????? capacity (?? ??????? ??????) */
    assert(ring_init(&q, 0) == -1);
    assert(ring_init(&q, 3) == -1);
    assert(ring_init(&q, 100) == -1);

    /* ??????? 1 */
    assert(ring_init(&q, 1) == 0);
    assert(ring_pop(&q, &x) == -1);
    assert(ring_push(&q, 7) == 0);
    assert(ring_push(&q, 8) == -1); /* ???????????? */
    assert(ring_pop(&q, &x) == 0 && x == 7);
    assert(ring_pop(&q, &x) == -1);
    ring_free(&q);

    /* 10^6 ???????? push/pop: ???????? ??????????? ??????? ? ??????????? capacity */
    assert(ring_init(&q, 64) == 0);
    size_t cap0 = q.capacity;
    int next_push = 0;
    int next_pop = 0;

    /* ???????????? ???????? ?????? */
    for (int i = 0; i < 32; ++i) {
        assert(ring_push(&q, next_push++) == 0);
    }
    for (int step = 0; step < 1000000; ++step) {
        assert(ring_push(&q, next_push++) == 0);
        assert(ring_pop(&q, &x) == 0);
        assert(x == next_pop++);
        assert(q.size == 32);
        assert(q.capacity == cap0);
    }
    while (q.size > 0) {
        assert(ring_pop(&q, &x) == 0);
        assert(x == next_pop++);
    }
    assert(next_pop == next_push);
    assert(ring_pop(&q, &x) == -1);
    ring_free(&q);
    printf("[OK] ring (1,000,000 push/pop ops, cap=%zu constant)\n", cap0);
}

static void test_hmap(void) {
    hmap *m = hmap_new();
    assert(m != NULL);
    int v = 0;

    /* ?????? ??????? */
    assert(hmap_get(m, 123, &v) == -1);
    assert(hmap_remove(m, 123) == -1);

    /* ???? ??????? + ?????????? ?????????????? ????? */
    assert(hmap_put(m, 10, 100) == 0);
    assert(hmap_get(m, 10, &v) == 0 && v == 100);
    assert(hmap_put(m, 10, 200) == 0);
    assert(hmap_get(m, 10, &v) == 0 && v == 200);
    hmap_stats_t st;
    hmap_stats(m, &st);
    assert(st.size == 1);

    /* ???????? ????????????? ? ????????? ???????? */
    assert(hmap_remove(m, 10) == 0);
    assert(hmap_get(m, 10, &v) == -1);
    assert(hmap_remove(m, 10) == -1);

    /* ????? ?????? + ???????? rehash ??? alpha > 0.7 */
    const uint64_t N = 50000;
    for (uint64_t k = 0; k < N; ++k) {
        assert(hmap_put(m, k * 13 + 5, (int)(k ^ 0x55AA)) == 0);
    }
    /* ?????????? ??????? 3-?? ????? */
    for (uint64_t k = 0; k < N; k += 3) {
        assert(hmap_put(m, k * 13 + 5, (int)(k + 1000000)) == 0);
    }
    hmap_stats(m, &st);
    assert(st.size == N);
    assert(st.rehashes > 0);
    assert((double)st.size / (double)st.nbuckets <= 0.7);

    /* ???????? ?????? k ? ???????? ?????????? */
    for (uint64_t k = 0; k < N; k += 2) {
        assert(hmap_remove(m, k * 13 + 5) == 0);
    }
    for (uint64_t k = 0; k < N; ++k) {
        int res = hmap_get(m, k * 13 + 5, &v);
        if (k % 2 == 0) {
            assert(res == -1);
        } else {
            int expected = (k % 3 == 0) ? (int)(k + 1000000) : (int)(k ^ 0x55AA);
            assert(res == 0 && v == expected);
        }
    }

    hmap_free(m);
    printf("[OK] hmap (N=%llu, nbuckets=%zu, rehashes=%zu, max_chain=%zu)\n",
           (unsigned long long)N, st.nbuckets, st.rehashes, st.max_chain);
}

int main(void) {
    test_vec();
    test_list();
    test_ring();
    test_hmap();
    printf("ALL TESTS PASSED!\n");
    return 0;
}

#include "hmap.h"

#include <stdlib.h>

typedef struct hnode {
    uint64_t key;
    int value;
    struct hnode *next;
} hnode;

struct hmap {
    hnode **buckets;
    size_t nbuckets;
    size_t size;
    size_t rehashes;
    int auto_rehash;
};

static inline uint64_t hash_u64(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    return x;
}

static inline size_t bucket_index(uint64_t key, size_t nbuckets) {
    uint64_t h = hash_u64(key);
    if ((nbuckets & (nbuckets - 1)) == 0) {
        return (size_t)(h & (nbuckets - 1));
    }
    return (size_t)(h % nbuckets);
}

hmap *hmap_new_ex(size_t nbuckets, int auto_rehash) {
    if (nbuckets == 0) {
        nbuckets = 16;
    }
    hmap *m = (hmap *)malloc(sizeof(hmap));
    if (!m) {
        return NULL;
    }
    m->buckets = (hnode **)calloc(nbuckets, sizeof(hnode *));
    if (!m->buckets) {
        free(m);
        return NULL;
    }
    m->nbuckets = nbuckets;
    m->size = 0;
    m->rehashes = 0;
    m->auto_rehash = auto_rehash;
    return m;
}

hmap *hmap_new(void) {
    return hmap_new_ex(16, 1);
}

void hmap_free(hmap *m) {
    if (!m) {
        return;
    }
    for (size_t i = 0; i < m->nbuckets; ++i) {
        hnode *cur = m->buckets[i];
        while (cur) {
            hnode *nxt = cur->next;
            free(cur);
            cur = nxt;
        }
    }
    free(m->buckets);
    free(m);
}

static int hmap_rehash(hmap *m, size_t new_nbuckets) {
    hnode **new_buckets = (hnode **)calloc(new_nbuckets, sizeof(hnode *));
    if (!new_buckets) {
        return -1;
    }
    for (size_t i = 0; i < m->nbuckets; ++i) {
        hnode *cur = m->buckets[i];
        while (cur) {
            hnode *nxt = cur->next;
            size_t idx = bucket_index(cur->key, new_nbuckets);
            cur->next = new_buckets[idx];
            new_buckets[idx] = cur;
            cur = nxt;
        }
    }
    free(m->buckets);
    m->buckets = new_buckets;
    m->nbuckets = new_nbuckets;
    m->rehashes++;
    return 0;
}

int hmap_put(hmap *m, uint64_t key, int value) {
    size_t idx = bucket_index(key, m->nbuckets);
    for (hnode *cur = m->buckets[idx]; cur; cur = cur->next) {
        if (cur->key == key) {
            cur->value = value;
            return 0;
        }
    }
    /* ??????????? ??? load factor > 0.7: (size + 1) / nbuckets > 7 / 10 */
    if (m->auto_rehash && (m->size + 1) * 10 > m->nbuckets * 7) {
        if (hmap_rehash(m, m->nbuckets * 2) != 0) {
            return -1;
        }
        idx = bucket_index(key, m->nbuckets);
    }
    hnode *n = (hnode *)malloc(sizeof(hnode));
    if (!n) {
        return -1;
    }
    n->key = key;
    n->value = value;
    n->next = m->buckets[idx];
    m->buckets[idx] = n;
    m->size++;
    return 0;
}

int hmap_get(const hmap *m, uint64_t key, int *value) {
    size_t idx = bucket_index(key, m->nbuckets);
    for (const hnode *cur = m->buckets[idx]; cur; cur = cur->next) {
        if (cur->key == key) {
            if (value) {
                *value = cur->value;
            }
            return 0;
        }
    }
    return -1;
}

int hmap_remove(hmap *m, uint64_t key) {
    size_t idx = bucket_index(key, m->nbuckets);
    hnode **pp = &m->buckets[idx];
    while (*pp) {
        if ((*pp)->key == key) {
            hnode *victim = *pp;
            *pp = victim->next;
            free(victim);
            m->size--;
            return 0;
        }
        pp = &(*pp)->next;
    }
    return -1;
}

void hmap_stats(const hmap *m, hmap_stats_t *st) {
    st->size = m->size;
    st->nbuckets = m->nbuckets;
    st->non_empty_buckets = 0;
    st->collisions = 0;
    st->max_chain = 0;
    st->rehashes = m->rehashes;
    for (size_t i = 0; i < m->nbuckets; ++i) {
        size_t len = 0;
        for (const hnode *cur = m->buckets[i]; cur; cur = cur->next) {
            len++;
        }
        if (len > 0) {
            st->non_empty_buckets++;
            if (len > 1) {
                st->collisions += (len - 1);
            }
            if (len > st->max_chain) {
                st->max_chain = len;
            }
        }
    }
}

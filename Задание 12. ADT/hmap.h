#ifndef HMAP_H
#define HMAP_H

#include <stddef.h>
#include <stdint.h>

typedef struct hmap hmap; /* ???????????? ??? */

hmap *hmap_new(void);
hmap *hmap_new_ex(size_t nbuckets, int auto_rehash);
void  hmap_free(hmap *m);
int   hmap_put(hmap *m, uint64_t key, int value);
int   hmap_get(const hmap *m, uint64_t key, int *value);
int   hmap_remove(hmap *m, uint64_t key);

typedef struct {
    size_t size;
    size_t nbuckets;
    size_t non_empty_buckets;
    size_t collisions;
    size_t max_chain;
    size_t rehashes;
} hmap_stats_t;

void hmap_stats(const hmap *m, hmap_stats_t *st);

#endif

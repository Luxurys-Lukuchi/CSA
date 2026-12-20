#include "vec.h"

#include <stdint.h>
#include <stdlib.h>
#include <string.h>

void vec_init(vec *v) {
    v->data = NULL;
    v->size = 0;
    v->capacity = 0;
}

void vec_free(vec *v) {
    free(v->data);
    v->data = NULL;
    v->size = 0;
    v->capacity = 0;
}

static int vec_grow(vec *v) {
    size_t new_cap = (v->capacity == 0) ? 8 : v->capacity * 2;
    if (new_cap < v->capacity || new_cap > SIZE_MAX / sizeof(int)) {
        return -1;
    }
    int *tmp = (int *)realloc(v->data, new_cap * sizeof(int));
    if (!tmp) {
        return -1;
    }
    v->data = tmp;
    v->capacity = new_cap;
    return 0;
}

int vec_push(vec *v, int x) {
    if (v->size == v->capacity && vec_grow(v) != 0) {
        return -1;
    }
    v->data[v->size++] = x;
    return 0;
}

int vec_push_front(vec *v, int x) {
    if (v->size == v->capacity && vec_grow(v) != 0) {
        return -1;
    }
    if (v->size > 0) {
        memmove(v->data + 1, v->data, v->size * sizeof(int));
    }
    v->data[0] = x;
    v->size++;
    return 0;
}

int vec_pop(vec *v, int *x) {
    if (v->size == 0) {
        return -1;
    }
    v->size--;
    if (x) {
        *x = v->data[v->size];
    }
    return 0;
}

int vec_get(const vec *v, size_t i, int *x) {
    if (i >= v->size) {
        return -1;
    }
    if (x) {
        *x = v->data[i];
    }
    return 0;
}

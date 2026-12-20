#include "ring.h"

#include <stdint.h>
#include <stdlib.h>

int ring_init(ring *q, size_t capacity) {
    q->data = NULL;
    q->capacity = 0;
    q->head = 0;
    q->size = 0;

    if (capacity == 0 || (capacity & (capacity - 1)) != 0 || capacity > SIZE_MAX / sizeof(int)) {
        return -1;
    }
    q->data = (int *)malloc(capacity * sizeof(int));
    if (!q->data) {
        return -1;
    }
    q->capacity = capacity;
    return 0;
}

int ring_push(ring *q, int x) {
    if (q->size == q->capacity) {
        return -1;
    }
    size_t tail = (q->head + q->size) & (q->capacity - 1);
    q->data[tail] = x;
    q->size++;
    return 0;
}

int ring_pop(ring *q, int *x) {
    if (q->size == 0) {
        return -1;
    }
    if (x) {
        *x = q->data[q->head];
    }
    q->head = (q->head + 1) & (q->capacity - 1);
    q->size--;
    return 0;
}

void ring_free(ring *q) {
    free(q->data);
    q->data = NULL;
    q->capacity = 0;
    q->head = 0;
    q->size = 0;
}

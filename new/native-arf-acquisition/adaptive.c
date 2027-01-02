/* Worst-case adaptive depth for reading Arf from linear queries of the J8 refinement. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int J8[8] = {22, 41, 73, 134, 97, 146, 148, 104};
static uint8_t Q[256];

static int parity(int x) { return __builtin_popcount((unsigned)x) & 1; }

static int B(int x, int y) {
    int v = 0;
    for (int i = 0; i < 8; i++) if ((x >> i) & 1) v ^= J8[i];
    return parity(v & y);
}

static void build_q(void) {
    for (int x = 0; x < 256; x++) {
        int t = 0;
        for (int i = 0; i < 8; i++) if ((x >> i) & 1)
            for (int j = i + 1; j < 8; j++) if ((x >> j) & 1)
                t ^= B(1 << i, 1 << j);
        Q[x] = (uint8_t)t;
    }
}

typedef struct { uint64_t w[4]; } Bits;
static void bits_zero(Bits *b) { b->w[0] = b->w[1] = b->w[2] = b->w[3] = 0; }
static void bits_set(Bits *b, int x) { b->w[x >> 6] |= 1ULL << (x & 63); }
static int bits_get(const Bits *b, int x) { return (int)((b->w[x >> 6] >> (x & 63)) & 1ULL); }

static uint64_t mix64(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    return x;
}

static uint64_t bits_hash(const Bits *b) {
    return mix64(b->w[0]) ^ (mix64(b->w[1]) << 1) ^ (mix64(b->w[2]) << 7) ^ (mix64(b->w[3]) << 13);
}
static int bits_eq(const Bits *a, const Bits *b) {
    return a->w[0] == b->w[0] && a->w[1] == b->w[1] && a->w[2] == b->w[2] && a->w[3] == b->w[3];
}

enum { SUB_CAP = 1 << 20, DEPTH_CAP = 1 << 23 };
static Bits sub_key[SUB_CAP];
static uint8_t sub_used[SUB_CAP];
static int sub_count;
static Bits depth_key[DEPTH_CAP];
static uint8_t depth_val[DEPTH_CAP];
static uint8_t depth_used[DEPTH_CAP];

static int sub_insert(const Bits *k) {
    uint64_t h = bits_hash(k) & (SUB_CAP - 1);
    for (int n = 0; n < SUB_CAP; n++) {
        if (!sub_used[h]) { sub_used[h] = 1; sub_key[h] = *k; sub_count++; return 1; }
        if (bits_eq(&sub_key[h], k)) return 0;
        h = (h + 1) & (SUB_CAP - 1);
    }
    exit(8);
}

static void depth_put(const Bits *k, int v) {
    uint64_t h = bits_hash(k) & (DEPTH_CAP - 1);
    for (int n = 0; n < DEPTH_CAP; n++) {
        if (!depth_used[h]) { depth_used[h] = 1; depth_key[h] = *k; depth_val[h] = (uint8_t)v; return; }
        if (bits_eq(&depth_key[h], k)) { depth_val[h] = (uint8_t)v; return; }
        h = (h + 1) & (DEPTH_CAP - 1);
    }
    exit(9);
}

static int depth_get(const Bits *k) {
    uint64_t h = bits_hash(k) & (DEPTH_CAP - 1);
    for (int n = 0; n < DEPTH_CAP; n++) {
        if (!depth_used[h]) { fprintf(stderr, "missing depth\n"); exit(3); }
        if (bits_eq(&depth_key[h], k)) return depth_val[h];
        h = (h + 1) & (DEPTH_CAP - 1);
    }
    exit(3);
}

static void members_of(const Bits *S, uint8_t *members, int *count) {
    int n = 0;
    for (int x = 0; x < 256; x++) if (bits_get(S, x)) members[n++] = (uint8_t)x;
    *count = n;
}

int main(void) {
    setvbuf(stderr, NULL, _IONBF, 0);
    build_q();
    Bits zero; bits_zero(&zero); bits_set(&zero, 0);
    static Bits queue[500000];
    int qh = 0, qt = 0;
    sub_insert(&zero);
    queue[qt++] = zero;
    while (qh < qt) {
        Bits S = queue[qh++];
        uint8_t members[256]; int count = 0;
        members_of(&S, members, &count);
        if (count == 256) continue;
        for (int v = 1; v < 256; v++) {
            if (bits_get(&S, v)) continue;
            Bits NS = S;
            for (int i = 0; i < count; i++) bits_set(&NS, members[i] ^ v);
            if (sub_insert(&NS)) queue[qt++] = NS;
        }
    }
    if (sub_count != 417199) { fprintf(stderr, "subspace count %d\n", sub_count); return 5; }
    fprintf(stderr, "subspaces %d\n", sub_count);

    for (int c = 0; c < 256; c++) {
        Bits k; bits_zero(&k); bits_set(&k, c);
        depth_put(&k, 0);
    }

    int expected_aff[9] = {0, 32640, 690880, 3108960, 3212592, 777240, 43180, 510, 1};
    printf("{\n");
    int full_depth = -1;
    for (int d = 1; d <= 8; d++) {
        int affine = 0, live = 0, md = 0, nsub = 0;
        int hist[16] = {0};
        for (int h = 0; h < SUB_CAP; h++) {
            if (!sub_used[h]) continue;
            uint8_t members[256]; int count = 0;
            members_of(&sub_key[h], members, &count);
            if (count != (1 << d)) continue;
            nsub++;
            int basis[8], lead[8], dim = 0, hh[8] = {0};
            for (int i = 0; i < count; i++) {
                int x = members[i];
                for (int b = 7; b >= 0; b--) if ((x >> b) & 1) {
                    if (hh[b]) x ^= hh[b];
                    else { hh[b] = x; basis[dim++] = x; break; }
                }
            }
            for (int r = 0; r < dim; r++) {
                lead[r] = 31 - __builtin_clz((unsigned)basis[r]);
                for (int k = 0; k < dim; k++) if (k != r && ((basis[k] >> lead[r]) & 1)) basis[k] ^= basis[r];
            }
            uint8_t seen[256];
            memset(seen, 0, sizeof seen);
            for (int c0 = 0; c0 < 256; c0++) {
                if (seen[c0]) continue;
                Bits key; bits_zero(&key);
                uint8_t pts[256];
                int same = 1, first = Q[c0 ^ members[0]];
                for (int i = 0; i < count; i++) {
                    int p = c0 ^ members[i];
                    seen[p] = 1;
                    pts[i] = (uint8_t)p;
                    bits_set(&key, p);
                    if (Q[p] != first) same = 0;
                }
                affine++;
                if (same) { depth_put(&key, 0); hist[0]++; continue; }
                live++;
                int off = pts[0];
                for (int i = 1; i < count; i++) if (pts[i] < off) off = pts[i];
                uint8_t coord[256];
                for (int i = 0; i < count; i++) {
                    int xx = pts[i] ^ off, c = 0;
                    for (int r = 0; r < dim; r++) if ((xx >> lead[r]) & 1) { c |= 1 << r; xx ^= basis[r]; }
                    if (xx) { fprintf(stderr, "coord fail\n"); return 6; }
                    coord[i] = (uint8_t)c;
                }
                int best = 99;
                for (int f = 1; f < (1 << dim); f++) {
                    Bits left, right; bits_zero(&left); bits_zero(&right);
                    for (int i = 0; i < count; i++) {
                        if (parity(coord[i] & f) == 0) bits_set(&left, pts[i]);
                        else bits_set(&right, pts[i]);
                    }
                    int w = 1 + depth_get(&left);
                    int wr = 1 + depth_get(&right);
                    if (wr > w) w = wr;
                    if (w < best) best = w;
                }
                depth_put(&key, best);
                hist[best]++;
                if (best > md) md = best;
                if ((affine & 0x3ffff) == 0) fprintf(stderr, "dim %d affine %d\n", d, affine);
            }
        }
        if (affine != expected_aff[d]) {
            fprintf(stderr, "dim %d affine %d expected %d\n", d, affine, expected_aff[d]);
            return 7;
        }
        printf("  \"%d\": {\"subspaces\": %d, \"affine\": %d, \"live\": %d, \"maxdepth\": %d, \"hist\": {",
               d, nsub, affine, live, md);
        int first = 1;
        for (int k = 0; k < 16; k++) if (hist[k]) {
            if (!first) printf(", ");
            printf("\"%d\": %d", k, hist[k]);
            first = 0;
        }
        printf("}}%s\n", d == 8 ? "" : ",");
        fflush(stdout);
        if (d == 8) full_depth = md;
        fprintf(stderr, "dim %d maxdepth %d live %d\n", d, md, live);
    }
    printf("  ,\"full\": %d\n}\n", full_depth);
    return 0;
}

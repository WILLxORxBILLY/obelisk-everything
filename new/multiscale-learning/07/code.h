#pragma once
#include <stdint.h>
typedef uint8_t u8;
// Bits 0..6 correspond to K1..7. Message bits 0..2 are n,d,h.
static inline u8 encode(u8 m) {
    u8 n=m&1, d=m>>1&1, h=m>>2&1;
    u8 row=n|(d<<1)|((n^d)<<2);
    return row | ((row^(h?7:0))<<3) | (h<<6);
}
static inline u8 decode(u8 w) {
    for (u8 m=0;m<8;m++) {
        u8 e=w^encode(m);
        if (!(e&(e-1))) return m;
    }
    return 255;
}
static inline u8 cells(u8 taps) {return (taps^(taps<<1))&127;}
enum {EMPTY=6, RESERVED=5, SAFE=0x5a, BUSY=0};

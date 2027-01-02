// ATmega1284P. No operating system, interrupts, external clock input or command port.
#include <avr/io.h>
#include <avr/wdt.h>
#include <avr/eeprom.h>
#include <util/delay.h>
#include "code.h"
#define B(n) (1u<<(n))
#define STB B(4)
#define XY B(6)
#define TARGET B(7)
#define ARM 24
#define INHIBIT B(5)
static uint8_t EEMEM guard, virgin;
static void wait_ms(uint16_t n){
    while(n--){wdt_reset();_delay_ms(1);}
}
static void send(u8 c){
    while(!(UCSR0A&B(UDRE0))) {}
    UDR0=c;
}
static void hex(u8 x){
    const char *s="0123456789ABCDEF";
    send(s[x>>4]); send(s[x&15]);
}
static void event(u8 tag,u8 x){
    send(tag);hex(x);send('\n');
}
__attribute__((noreturn)) static void fault(u8 reason){
    PORTB=0; PORTA=0; PORTD=XY|TARGET;
    event('F',reason);
    for (;;) wdt_reset();
}
static void mark(u8 *addr,u8 val){
    eeprom_update_byte(addr,val);
    eeprom_busy_wait();
    if(eeprom_read_byte(addr)!=val) fault(1);
}
static uint16_t adc(u8 sel){
    ADMUX=sel; // external 2.5 V reference
    for(u8 i=0;i<2;i++){
        ADCSRA|=B(ADSC);
        while(ADCSRA&B(ADSC)) {}
    }
    return ADC;
}
static u8 supply(void){
    uint16_t v=adc(1);
    if(v<955 || v>975) fault(2);
    return v-900;
}
// Timer1 normal mode. First compare clears OC1A while both banks are off.
// Second sets it (inhibits both banks). No interrupt or polling needed for cutoff.
static void timer(u8 set,uint16_t ticks){
    TCCR1B=0;
    TCNT1=0; OCR1A=ticks;
    TCCR1A=B(COM1A1)|(set?B(COM1A0):0);
    TIFR1=B(OCF1A);
    TCCR1B=B(CS10);
}
static void pulse(u8 index){
    PORTA=0; PORTB=index&7;
    wait_ms(2);
    supply();
    if(adc(0)>4) fault(3);
    timer(0,100);
    while(!(TIFR1&B(OCF1A))) {}
    timer(1,20000);
    PORTB=(index&7)|((index&8)?16:8);
    uint16_t lo=1023,hi=0,vl=1023,vh=0;
    wait_ms(6);
    for(u8 i=0;i<12;i++){
        uint16_t cur=adc(0),v=adc(1);
        if(cur<lo) lo=cur;
        if(cur>hi) hi=cur;
        if(v<vl) vl=v;
        if(v>vh) vh=v;
    }
    while(!(TIFR1&B(OCF1A))) {}
    PORTB=0; TCCR1B=0;
    wait_ms(20);
    uint16_t off=adc(0);
    send('P');hex(index);hex(lo>>8);hex(lo);hex(hi>>8);hex(hi);
    hex(vl>>8);hex(vl);hex(vh>>8);hex(vh);hex(off>>8);hex(off);send('\n');
    if(lo<26 || hi>43 || off>4 || vl<955 || vh>975) fault(4);
    wait_ms(1000);
}
// Complementary rail traversal. Every pair must be one-hot and invert.
// Read K7 independently at the ISP-end witness too.
static u8 sample(u8 rail){
    PORTA=rail;
    _delay_us(250);
    u8 a=PINA,b=PINB,c=PINC,d=PIND;
    uint16_t raw=c|((uint16_t)(a&0xf0)<<4)|((uint16_t)(b&0x60)<<7);
    u8 terminal=(b>>7)|((d&1)<<1);
    if(terminal!=(raw>>12)) fault(5);
    if(!rail){
        if(raw) fault(6);
        return 0;
    }
    u8 taps=0;
    for(u8 i=0;i<7;i++,raw>>=2){
        u8 pair=raw&3;
        if(pair!=1 && pair!=2) fault(7);
        if(pair==2) taps|=B(i);
    }
    return taps;
}
static u8 scan(void){
    u8 result=255;
    for(u8 j=0;j<4;j++){
        sample(0);
        u8 a=sample(4),b=sample(8);
        PORTA=0;
        if((a^b)!=127 || (j && a!=result)) fault(8);
        result=a;
        wait_ms(2);
    }
    return result;
}
static u8 read_cells(void){return cells(scan());}
static void put(u8 i,u8 bit){
    u8 old=read_cells(), mask=B(i);
    if(((old>>i)&1)==bit) return;
    for(u8 trial=0;trial<2;trial++){
        pulse(2*i+trial);
        u8 after=read_cells();
        if((old^after)==mask) return;
        if(after!=old) fault(9);
    }
    fault(10);
}
static void install(u8 w){
    for(u8 i=0;i<7;i++) put(i,(w>>i)&1);
    if(read_cells()!=w) fault(11);
}
// No stored address, polarity bit, phase or payload consulted by this decoder.
static u8 scrub(void){
    u8 w=read_cells(),m=decode(w);
    if(m==255 || m==RESERVED) fault(12);
    if(w!=encode(m)){
        event('C',w^encode(m));
        install(encode(m));
        event('V',read_cells());
    }
    return m;
}
static void begin(u8 xy){
    mark(&guard,BUSY);
    u8 n=(xy&1)&(xy>>1);
    install(encode(n?7:4));
    mark(&guard,SAFE);
    event('N',read_cells());
}
static void update(u8 target){
    u8 p=scrub();
    if(p!=4 && p!=7) fault(13);
    mark(&guard,BUSY);
    // Actual physical first tap on the later target rail determines D.
    u8 taps=scan();
    u8 d=sample(target?8:4)&1;
    PORTA=0;
    if(d!=((taps&1)^target)) fault(14);
    put(1,d);
    put(4,d);
}
// Fresh zero-rail read only. Has no input argument or saved target.
__attribute__((noinline)) static void finish(void){
    u8 taps=scan(), r=(taps>>1)&1;
    u8 w=cells(taps);
    if(((w>>1)^(w>>4))&1) fault(15);
    put(2,r); put(5,r); put(3,w&1); put(6,0);
    if(read_cells()!=encode(w&3)) fault(16);
    mark(&guard,SAFE);
    event('R',read_cells());
}
static void commission(void){
    // Only on a freshly erased part. All tests marked separately from live data.
    event('B',0);
    for(u8 u=0;u<8;u++){
        begin(u>>1);
        update(u&1);
        finish();
        u8 n=(u>>1)&(u>>2)&1;
        u8 m=n|((n^(u&1))<<1);
        if(scrub()!=m) fault(17);
        if(u<7){
            put(u,1^((encode(m)>>u)&1));
            if(scrub()!=m) fault(18);
        }
    }
    mark(&guard,BUSY);
    install(encode(EMPTY));
    mark(&guard,SAFE);
    mark(&virgin,0);
    event('B',1);
}
static u8 take(u8 ready){
    for(;;){
        supply();
        if(eeprom_read_byte(&guard)==SAFE) scrub();
        if(PIND&STB){wait_ms(5);continue;}
        PORTD=ready;
        while(!(PIND&STB)){
            wait_ms(5);
            supply();
            if(eeprom_read_byte(&guard)==SAFE) scrub();
        }
        u8 s=PIND&28;
        wait_ms(3);
        if((PIND&28)!=s || !(s&STB)) fault(19);
        PORTD=0;
        while(PIND&STB) wait_ms(1);
        wait_ms(3);
        return (s>>2)&3;
    }
}
int main(void){
    MCUSR=0; wdt_disable();
    PORTA=PORTB=PORTC=PORTD=0;
    DDRA=12; DDRB=31; DDRC=0; DDRD=XY|TARGET|INHIBIT|B(1);
    UBRR0=25; UCSR0B=B(TXEN0); UCSR0C=B(UCSZ01)|B(UCSZ00);
    ADCSRA=B(ADEN)|B(ADPS1)|B(ADPS0);
    DIDR0=3;
    wdt_enable(WDTO_250MS);
    timer(1,100);
    while(!(TIFR1&B(OCF1A))) {}
    TCCR1B=0;
    wait_ms(1100);
    supply();
    if(eeprom_read_byte(&virgin)!=0) commission();
    for(;;){
        u8 m=EMPTY;
        if(eeprom_read_byte(&guard)==SAFE){
            m=scrub(); event('S',read_cells());
        }else event('X',0);
        if(m!=4 && m!=7) begin(take(XY));
        update(take(TARGET)&1);
        finish();
    }
}

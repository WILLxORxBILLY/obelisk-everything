// Peripheral model for the *linked* AVR image. No access to controller SRAM.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <assert.h>
#include "sim_avr.h"
#include "sim_elf.h"
#include "avr_ioport.h"
#include "avr_adc.h"
#include "avr_uart.h"
#include "avr_eeprom.h"
#include "sim_cycle_timers.h"
static avr_t *a;
static unsigned w,reverse,mode,stim,bank,inh=1,strobe,ready,done,ntx,rail;
static int coil=-1;
static uint64_t start;
static avr_irq_t *pin(char p,int i){
    return avr_io_getirq(a,AVR_IOCTL_IOPORT_GETIRQ(p),i);
}
static void inputs(char port,unsigned mask,unsigned v){
    avr_ioport_external_t e={.name=port,.mask=mask,.value=v&mask};
    avr_ioctl(a,AVR_IOCTL_IOPORT_SET_EXTERNAL(port),&e);
    for(int i=0;i<8;i++) if(mask>>i&1) avr_raise_irq(pin(port,i),v>>i&1);
}
static void contacts(void){
    unsigned c=0,r=rail;
    for(int i=0;i<7;i++){
        if(w>>i&1)r=((r&1)<<1)|(r>>1);
        unsigned local=r;
        if(mode==3 && i==1) local=0;
        if(mode==4 && i==2 && r) local=3;
        if(mode==5 && i==3) local=((r&1)<<1)|(r>>1);
        c|=local<<(2*i);
    }
    inputs('C',255,c);
    inputs('A',240,c>>4);
    inputs('B',224,((c>>7)&96)|((r&1)<<7));
    inputs('D',29,((r>>1)^(mode==6))|strobe);
}
static void probe(avr_irq_t *irq,uint32_t v,void *p){
    rail=(v>>2)&3;
    assert(rail!=3);
    contacts();
}
static void drive(void){
    assert((bank&24)!=24);
    int select=inh||!(bank&24)?-1:(bank&7)+((bank&16)?8:0);
    if(select==coil)return;
    if(select>=0){
        assert(coil<0 && select<14 && rail==0);
        start=a->cycle;
    }else{
        assert(coil>=0);
        unsigned len=a->cycle-start;
        unsigned i=coil/2,goal=(coil^ (reverse>>i))&1;
        if(mode!=1 && mode!=2)w=(w&~(1u<<i))|(goal<<i);
        if(mode==7)w^=1u<<((i+1)%7);
        printf("@ %u %d %u %02X\n",(unsigned)start,coil,len,w);
        assert(len>=19950 && len<=20050);
        contacts();
    }
    coil=select;
}
static void address(avr_irq_t *irq,uint32_t v,void *p){bank=v&31;drive();}
static void inhibit(avr_irq_t *irq,uint32_t v,void *p){inh=v&1;drive();}
static void adc(avr_irq_t *irq,uint32_t v,void *p){
    avr_irq_t *base=avr_io_getirq(a,AVR_IOCTL_ADC_GETIRQ,0);
    avr_raise_irq(base,coil<0||mode==2?0:mode==8?150:82);
    avr_raise_irq(base+1,mode==9?2100:2354);
}
static char line[100];
static void tx(avr_irq_t *irq,uint32_t v,void *p){
    if(v!='\n'){assert(ntx<98);line[ntx++]=v;return;}
    line[ntx]=0;ntx=0;
    puts(line);
    if(line[0]=='F')done=1;
    if(mode!=0 || stim>7){
        if(line[0]=='S'||line[0]=='X')done=1;
    }
}
static avr_cycle_count_t offer(avr_t *avr,avr_cycle_count_t when,void *unused){
    if(!ready)return 0;
    strobe=16|((ready==64?stim>>1:stim&1)<<2);
    contacts();
    return 0;
}
static void respond(avr_irq_t *irq,uint32_t v,void *p){
    unsigned r=v&192;
    if(mode || stim>7 || r==192 || ready==r)return;
    if(r){
        ready=r;
        printf("? %u %02X\n",r,w);
        avr_cycle_timer_register(a,20000,offer,0);
    }else if(ready){
        if(ready==128)stim=8;
        ready=0;strobe=0;contacts();
    }
}
// arguments mode, initial contact word, per-cell coil order, stimulus, guard, virgin
int main(int argc,char **argv){
    assert(argc==7);
    mode=atoi(argv[1]);w=atoi(argv[2]);reverse=atoi(argv[3]);stim=atoi(argv[4]);
    elf_firmware_t fw={0};
    if(elf_read_firmware("seven.elf",&fw))return 2;
    a=avr_make_mcu_by_name("atmega1284p");
    assert(a);avr_init(a);
    a->frequency=1000000;a->vcc=a->avcc=5180;a->aref=2500;
    avr_load_firmware(a,&fw);
    uint8_t ee[]={atoi(argv[6]),atoi(argv[5])};
    avr_eeprom_desc_t e={.ee=ee,.size=2};
    avr_ioctl(a,AVR_IOCTL_EEPROM_SET,&e);
    uint32_t flags=0;
    avr_ioctl(a,AVR_IOCTL_UART_SET_FLAGS('0'),&flags);
    avr_irq_register_notify(avr_io_getirq(a,AVR_IOCTL_UART_GETIRQ('0'),UART_IRQ_OUTPUT),tx,0);
    avr_irq_register_notify(avr_io_getirq(a,AVR_IOCTL_ADC_GETIRQ,ADC_IRQ_OUT_TRIGGER),adc,0);
    avr_irq_register_notify(pin('A',IOPORT_IRQ_REG_PORT),probe,0);
    avr_irq_register_notify(pin('B',IOPORT_IRQ_REG_PORT),address,0);
    avr_irq_register_notify(pin('D',IOPORT_IRQ_REG_PORT),respond,0);
    avr_irq_register_notify(pin('D',5),inhibit,0);
    contacts();
    while(!done && a->cycle<220000000 && a->state!=cpu_Crashed){
        if(mode==10 && coil>=0 && a->cycle-start>=500){
            a->flash[0x6000]=0xff; a->flash[0x6001]=0xcf; a->pc=0x6000;
        }
        avr_run(a);
        if(mode==10 && start && coil<0)done=1;
    }
    printf("end %u %02X\n",(unsigned)a->cycle,w);
    assert(done && coil<0);
    avr_terminate(a);
    return 0;
}

;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.4.0 #14620 (Linux)
;--------------------------------------------------------
	.module main
	.optsdcc -mstm8
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _printf
	.globl _init_uart1
	.globl _delay_us
	.globl _milis
	.globl _init_milis
	.globl _TIM2_GetCounter
	.globl _TIM2_Cmd
	.globl _TIM2_TimeBaseInit
	.globl _GPIO_ReadInputPin
	.globl _GPIO_WriteLow
	.globl _GPIO_WriteHigh
	.globl _GPIO_Init
	.globl _CLK_HSIPrescalerConfig
	.globl _init
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area INITIALIZED
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area DABS (ABS)

; default segment ordering for linker
	.area HOME
	.area GSINIT
	.area GSFINAL
	.area CONST
	.area INITIALIZER
	.area CODE

;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME
__interrupt_vect:
	int s_GSINIT ; reset
	int _TRAP_IRQHandler ; trap
	int _TLI_IRQHandler ; int0
	int _AWU_IRQHandler ; int1
	int _CLK_IRQHandler ; int2
	int _EXTI_PORTA_IRQHandler ; int3
	int _EXTI_PORTB_IRQHandler ; int4
	int _EXTI_PORTC_IRQHandler ; int5
	int _EXTI_PORTD_IRQHandler ; int6
	int _EXTI_PORTE_IRQHandler ; int7
	int _CAN_RX_IRQHandler ; int8
	int _CAN_TX_IRQHandler ; int9
	int _SPI_IRQHandler ; int10
	int _TIM1_UPD_OVF_TRG_BRK_IRQHandler ; int11
	int _TIM1_CAP_COM_IRQHandler ; int12
	int _TIM2_UPD_OVF_BRK_IRQHandler ; int13
	int _TIM2_CAP_COM_IRQHandler ; int14
	int _TIM3_UPD_OVF_BRK_IRQHandler ; int15
	int _TIM3_CAP_COM_IRQHandler ; int16
	int _UART1_TX_IRQHandler ; int17
	int _UART1_RX_IRQHandler ; int18
	int _I2C_IRQHandler ; int19
	int _UART3_TX_IRQHandler ; int20
	int _UART3_RX_IRQHandler ; int21
	int _ADC2_IRQHandler ; int22
	int _TIM4_UPD_OVF_IRQHandler ; int23
	int _EEPROM_EEC_IRQHandler ; int24
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME
	.area GSINIT
	.area GSFINAL
	.area GSINIT
	call	___sdcc_external_startup
	tnz	a
	jreq	__sdcc_init_data
	jp	__sdcc_program_startup
__sdcc_init_data:
; stm8_genXINIT() start
	ldw x, #l_DATA
	jreq	00002$
00001$:
	clr (s_DATA - 1, x)
	decw x
	jrne	00001$
00002$:
	ldw	x, #l_INITIALIZER
	jreq	00004$
00003$:
	ld	a, (s_INITIALIZER - 1, x)
	ld	(s_INITIALIZED - 1, x), a
	decw	x
	jrne	00003$
00004$:
; stm8_genXINIT() end
	.area GSFINAL
	jp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME
	.area HOME
__sdcc_program_startup:
	jp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CODE
;	inc/delay.h: 18: static inline void _delay_cycl( unsigned short __ticks )
; genLabel
;	-----------------------------------------
;	 function _delay_cycl
;	-----------------------------------------
;	Register assignment is optimal.
;	Stack space usage: 0 bytes.
__delay_cycl:
; genReceive
;	inc/delay.h: 29: __asm__("nop\n nop\n"); 
;	genInline
	nop
	nop
;	inc/delay.h: 30: do { 		// ASM: ldw X, #tick; lab$: decw X; tnzw X; jrne lab$
; genAssign
; genLabel
00101$:
;	inc/delay.h: 31: __ticks--;//      2c;                 1c;     2c    ; 1/2c   
; genMinus
	decw	x
;	inc/delay.h: 32: } while ( __ticks );
; genIfx
	tnzw	x
	jreq	00121$
	jp	00101$
00121$:
;	inc/delay.h: 33: __asm__("nop\n");
;	genInline
	nop
; genLabel
00104$:
;	inc/delay.h: 43: }
; genEndFunction
	ret
;	inc/delay.h: 45: static inline void _delay_us( const unsigned short __us ){
; genLabel
;	-----------------------------------------
;	 function _delay_us
;	-----------------------------------------
;	Register assignment might be sub-optimal.
;	Stack space usage: 0 bytes.
__delay_us:
; genReceive
;	inc/delay.h: 46: _delay_cycl( (unsigned short)( T_COUNT(__us) ));
; genCast
; genAssign
	clrw	y
; genIPush
	pushw	x
	pushw	y
; genIPush
	push	#0x00
	push	#0x24
	push	#0xf4
	push	#0x00
; genCall
	call	__mullong
	addw	sp, #8
; genCast
; genAssign
; genIPush
	push	#0x40
	push	#0x42
	push	#0x0f
	push	#0x00
; genIPush
	pushw	x
	pushw	y
; genCall
	call	__divulong
	addw	sp, #8
; genRightShiftLiteral
	srlw	y
	rrcw	x
	srlw	y
	rrcw	x
	srlw	y
	rrcw	x
; genCast
; genAssign
; genPlus
	incw	x
;	inc/delay.h: 29: __asm__("nop\n nop\n"); 
;	genInline
	nop
	nop
;	inc/delay.h: 30: do { 		// ASM: ldw X, #tick; lab$: decw X; tnzw X; jrne lab$
; genAssign
; genLabel
00101$:
;	inc/delay.h: 31: __ticks--;//      2c;                 1c;     2c    ; 1/2c   
; genMinus
	decw	x
;	inc/delay.h: 32: } while ( __ticks );
; genIfx
	tnzw	x
	jreq	00122$
	jp	00101$
00122$:
;	inc/delay.h: 33: __asm__("nop\n");
;	genInline
	nop
;	inc/delay.h: 46: _delay_cycl( (unsigned short)( T_COUNT(__us) ));
; genLabel
00105$:
;	inc/delay.h: 47: }
; genEndFunction
	ret
;	./src/main.c: 23: void init(void)
; genLabel
;	-----------------------------------------
;	 function init
;	-----------------------------------------
;	Register assignment is optimal.
;	Stack space usage: 0 bytes.
_init:
;	./src/main.c: 25: CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1);      // taktovani MCU na 16MHz
; genSend
	clr	a
; genCall
	call	_CLK_HSIPrescalerConfig
;	./src/main.c: 26: init_milis();
; genCall
	call	_init_milis
;	./src/main.c: 27: init_uart1();
; genCall
	call	_init_uart1
;	./src/main.c: 29: GPIO_Init(TRIG_PORT, TRIG_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
; genIPush
	push	#0xc0
; genSend
	ld	a, #0x40
; genSend
	ldw	x, #0x5005
; genCall
	call	_GPIO_Init
;	./src/main.c: 30: GPIO_Init(ECHO_PORT, ECHO_PIN, GPIO_MODE_IN_FL_NO_IT);
; genIPush
	push	#0x00
; genSend
	ld	a, #0x10
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_Init
;	./src/main.c: 32: TIM2_TimeBaseInit(TIM2_PRESCALER_16, 0xFFFF);   //TIM2 číta po 1us
; genSend
	clrw	x
	decw	x
; genSend
	ld	a, #0x04
; genCall
	call	_TIM2_TimeBaseInit
;	./src/main.c: 33: TIM2_Cmd(ENABLE);
; genSend
	ld	a, #0x01
; genCall
	jp	_TIM2_Cmd
; genLabel
00101$:
;	./src/main.c: 34: }
; genEndFunction
	ret
;	./src/main.c: 37: int main(void)
; genLabel
;	-----------------------------------------
;	 function main
;	-----------------------------------------
;	Register assignment might be sub-optimal.
;	Stack space usage: 12 bytes.
_main:
	sub	sp, #12
;	./src/main.c: 40: uint32_t time = 0;
; genAssign
	clrw	x
	ldw	(0x07, sp), x
	ldw	(0x05, sp), x
;	./src/main.c: 45: init();
; genCall
	call	_init
;	./src/main.c: 47: while (1) {
; genLabel
00110$:
;	./src/main.c: 48: if (milis() - time > 1000 ) {
; genCall
	call	_milis
	ldw	(0x03, sp), x
	ldw	(0x01, sp), y
; genMinus
	ldw	x, (0x03, sp)
	subw	x, (0x07, sp)
	ldw	(0x0b, sp), x
	ld	a, (0x02, sp)
	sbc	a, (0x06, sp)
	ld	(0x0a, sp), a
	ld	a, (0x01, sp)
	sbc	a, (0x05, sp)
	ld	(0x09, sp), a
; genCmp
; genCmpTnz
	ldw	x, #0x03e8
	cpw	x, (0x0b, sp)
	clr	a
	sbc	a, (0x0a, sp)
	clr	a
	sbc	a, (0x09, sp)
	jrc	00156$
	jp	00110$
00156$:
; skipping generated iCode
;	./src/main.c: 49: time = milis();
; genCall
	call	_milis
	ldw	(0x07, sp), x
	ldw	(0x05, sp), y
;	./src/main.c: 52: HIGH(TRIG);
; genSend
	ld	a, #0x40
; genSend
	ldw	x, #0x5005
; genCall
	call	_GPIO_WriteHigh
;	./src/main.c: 53: delay_us(12);
; genSend
	ld	a, #0x0c
; genCall
	call	_delay_us
;	./src/main.c: 54: LOW(TRIG);
; genSend
	ld	a, #0x40
; genSend
	ldw	x, #0x5005
; genCall
	call	_GPIO_WriteLow
;	./src/main.c: 57: while (READ(ECHO) == 0);
; genLabel
00101$:
; genSend
	ld	a, #0x10
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_ReadInputPin
; genIfx
	tnz	a
	jrne	00157$
	jp	00101$
00157$:
;	./src/main.c: 58: time_rise = TIM2_GetCounter();
; genCall
	call	_TIM2_GetCounter
	ldw	(0x09, sp), x
;	./src/main.c: 61: while (READ(ECHO) == 1);
; genLabel
00104$:
; genSend
	ld	a, #0x10
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_ReadInputPin
; genIfx
	tnz	a
	jreq	00158$
	jp	00104$
00158$:
;	./src/main.c: 62: time_fall = TIM2_GetCounter();
; genCall
	call	_TIM2_GetCounter
;	./src/main.c: 64: time_echo = time_fall - time_rise;
; genMinus
	subw	x, (0x09, sp)
	ldw	(0x0b, sp), x
;	./src/main.c: 66: printf("cas: %u; vzdalenost: %u mm\n", time_echo, (uint16_t) 343L * time_echo /2000);
; genIPush
	ldw	x, (0x0b, sp)
	pushw	x
; genSend
	ldw	x, #0x0157
; genCall
	call	__mulint
; genCast
; genAssign
; genDivMod
	ldw	y, #0x07d0
	divw	x, y
; skipping iCode since result will be rematerialized
; skipping iCode since result will be rematerialized
; genIPush
	pushw	x
; genIPush
	ldw	x, (0x0d, sp)
	pushw	x
; genIPush
	push	#<(___str_0+0)
	push	#((___str_0+0) >> 8)
; genCall
	call	_printf
	addw	sp, #6
; genGoto
	jp	00110$
; genLabel
00112$:
;	./src/main.c: 69: }
; genEndFunction
	addw	sp, #12
	ret
	.area CODE
	.area CONST
	.area CONST
___str_0:
	.ascii "cas: %u; vzdalenost: %u mm"
	.db 0x0a
	.db 0x00
	.area CODE
	.area INITIALIZER
	.area CABS (ABS)

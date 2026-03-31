                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module main
                                      6 	.optsdcc -mstm8
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _printf
                                     13 	.globl _init_uart1
                                     14 	.globl _delay_us
                                     15 	.globl _milis
                                     16 	.globl _init_milis
                                     17 	.globl _TIM2_GetCounter
                                     18 	.globl _TIM2_Cmd
                                     19 	.globl _TIM2_TimeBaseInit
                                     20 	.globl _GPIO_ReadInputPin
                                     21 	.globl _GPIO_WriteLow
                                     22 	.globl _GPIO_WriteHigh
                                     23 	.globl _GPIO_Init
                                     24 	.globl _CLK_HSIPrescalerConfig
                                     25 	.globl _init
                                     26 ;--------------------------------------------------------
                                     27 ; ram data
                                     28 ;--------------------------------------------------------
                                     29 	.area DATA
                                     30 ;--------------------------------------------------------
                                     31 ; ram data
                                     32 ;--------------------------------------------------------
                                     33 	.area INITIALIZED
                                     34 ;--------------------------------------------------------
                                     35 ; Stack segment in internal ram
                                     36 ;--------------------------------------------------------
                                     37 	.area SSEG
      008F43                         38 __start__stack:
      008F43                         39 	.ds	1
                                     40 
                                     41 ;--------------------------------------------------------
                                     42 ; absolute external ram data
                                     43 ;--------------------------------------------------------
                                     44 	.area DABS (ABS)
                                     45 
                                     46 ; default segment ordering for linker
                                     47 	.area HOME
                                     48 	.area GSINIT
                                     49 	.area GSFINAL
                                     50 	.area CONST
                                     51 	.area INITIALIZER
                                     52 	.area CODE
                                     53 
                                     54 ;--------------------------------------------------------
                                     55 ; interrupt vector
                                     56 ;--------------------------------------------------------
                                     57 	.area HOME
      008000                         58 __interrupt_vect:
      008000 82 00 80 6F             59 	int s_GSINIT ; reset
      008004 82 00 82 DB             60 	int _TRAP_IRQHandler ; trap
      008008 82 00 82 DC             61 	int _TLI_IRQHandler ; int0
      00800C 82 00 82 DD             62 	int _AWU_IRQHandler ; int1
      008010 82 00 82 DE             63 	int _CLK_IRQHandler ; int2
      008014 82 00 82 DF             64 	int _EXTI_PORTA_IRQHandler ; int3
      008018 82 00 82 E0             65 	int _EXTI_PORTB_IRQHandler ; int4
      00801C 82 00 82 E1             66 	int _EXTI_PORTC_IRQHandler ; int5
      008020 82 00 82 E2             67 	int _EXTI_PORTD_IRQHandler ; int6
      008024 82 00 82 E3             68 	int _EXTI_PORTE_IRQHandler ; int7
      008028 82 00 82 E4             69 	int _CAN_RX_IRQHandler ; int8
      00802C 82 00 82 E5             70 	int _CAN_TX_IRQHandler ; int9
      008030 82 00 82 E6             71 	int _SPI_IRQHandler ; int10
      008034 82 00 82 E7             72 	int _TIM1_UPD_OVF_TRG_BRK_IRQHandler ; int11
      008038 82 00 82 E8             73 	int _TIM1_CAP_COM_IRQHandler ; int12
      00803C 82 00 82 E9             74 	int _TIM2_UPD_OVF_BRK_IRQHandler ; int13
      008040 82 00 82 EA             75 	int _TIM2_CAP_COM_IRQHandler ; int14
      008044 82 00 82 EB             76 	int _TIM3_UPD_OVF_BRK_IRQHandler ; int15
      008048 82 00 82 EC             77 	int _TIM3_CAP_COM_IRQHandler ; int16
      00804C 82 00 82 ED             78 	int _UART1_TX_IRQHandler ; int17
      008050 82 00 82 EE             79 	int _UART1_RX_IRQHandler ; int18
      008054 82 00 82 EF             80 	int _I2C_IRQHandler ; int19
      008058 82 00 82 F0             81 	int _UART3_TX_IRQHandler ; int20
      00805C 82 00 82 F1             82 	int _UART3_RX_IRQHandler ; int21
      008060 82 00 82 F2             83 	int _ADC2_IRQHandler ; int22
      008064 82 00 82 F3             84 	int _TIM4_UPD_OVF_IRQHandler ; int23
      008068 82 00 83 0D             85 	int _EEPROM_EEC_IRQHandler ; int24
                                     86 ;--------------------------------------------------------
                                     87 ; global & static initialisations
                                     88 ;--------------------------------------------------------
                                     89 	.area HOME
                                     90 	.area GSINIT
                                     91 	.area GSFINAL
                                     92 	.area GSINIT
      00806F CD 85 4C         [ 4]   93 	call	___sdcc_external_startup
      008072 4D               [ 1]   94 	tnz	a
      008073 27 03            [ 1]   95 	jreq	__sdcc_init_data
      008075 CC 80 6C         [ 2]   96 	jp	__sdcc_program_startup
      008078                         97 __sdcc_init_data:
                                     98 ; stm8_genXINIT() start
      008078 AE 00 00         [ 2]   99 	ldw x, #l_DATA
      00807B 27 07            [ 1]  100 	jreq	00002$
      00807D                        101 00001$:
      00807D 72 4F 00 00      [ 1]  102 	clr (s_DATA - 1, x)
      008081 5A               [ 2]  103 	decw x
      008082 26 F9            [ 1]  104 	jrne	00001$
      008084                        105 00002$:
      008084 AE 00 04         [ 2]  106 	ldw	x, #l_INITIALIZER
      008087 27 09            [ 1]  107 	jreq	00004$
      008089                        108 00003$:
      008089 D6 80 C7         [ 1]  109 	ld	a, (s_INITIALIZER - 1, x)
      00808C D7 00 00         [ 1]  110 	ld	(s_INITIALIZED - 1, x), a
      00808F 5A               [ 2]  111 	decw	x
      008090 26 F7            [ 1]  112 	jrne	00003$
      008092                        113 00004$:
                                    114 ; stm8_genXINIT() end
                                    115 	.area GSFINAL
      008092 CC 80 6C         [ 2]  116 	jp	__sdcc_program_startup
                                    117 ;--------------------------------------------------------
                                    118 ; Home
                                    119 ;--------------------------------------------------------
                                    120 	.area HOME
                                    121 	.area HOME
      00806C                        122 __sdcc_program_startup:
      00806C CC 82 00         [ 2]  123 	jp	_main
                                    124 ;	return from main will return to caller
                                    125 ;--------------------------------------------------------
                                    126 ; code
                                    127 ;--------------------------------------------------------
                                    128 	.area CODE
                                    129 ;	inc/delay.h: 18: static inline void _delay_cycl( unsigned short __ticks )
                                    130 ; genLabel
                                    131 ;	-----------------------------------------
                                    132 ;	 function _delay_cycl
                                    133 ;	-----------------------------------------
                                    134 ;	Register assignment is optimal.
                                    135 ;	Stack space usage: 0 bytes.
      008193                        136 __delay_cycl:
                                    137 ; genReceive
                                    138 ;	inc/delay.h: 29: __asm__("nop\n nop\n"); 
                                    139 ;	genInline
      008193 9D               [ 1]  140 	nop
      008194 9D               [ 1]  141 	nop
                                    142 ;	inc/delay.h: 30: do { 		// ASM: ldw X, #tick; lab$: decw X; tnzw X; jrne lab$
                                    143 ; genAssign
                                    144 ; genLabel
      008195                        145 00101$:
                                    146 ;	inc/delay.h: 31: __ticks--;//      2c;                 1c;     2c    ; 1/2c   
                                    147 ; genMinus
      008195 5A               [ 2]  148 	decw	x
                                    149 ;	inc/delay.h: 32: } while ( __ticks );
                                    150 ; genIfx
      008196 5D               [ 2]  151 	tnzw	x
      008197 27 03            [ 1]  152 	jreq	00121$
      008199 CC 81 95         [ 2]  153 	jp	00101$
      00819C                        154 00121$:
                                    155 ;	inc/delay.h: 33: __asm__("nop\n");
                                    156 ;	genInline
      00819C 9D               [ 1]  157 	nop
                                    158 ; genLabel
      00819D                        159 00104$:
                                    160 ;	inc/delay.h: 43: }
                                    161 ; genEndFunction
      00819D 81               [ 4]  162 	ret
                                    163 ;	inc/delay.h: 45: static inline void _delay_us( const unsigned short __us ){
                                    164 ; genLabel
                                    165 ;	-----------------------------------------
                                    166 ;	 function _delay_us
                                    167 ;	-----------------------------------------
                                    168 ;	Register assignment might be sub-optimal.
                                    169 ;	Stack space usage: 0 bytes.
      00819E                        170 __delay_us:
                                    171 ; genReceive
                                    172 ;	inc/delay.h: 46: _delay_cycl( (unsigned short)( T_COUNT(__us) ));
                                    173 ; genCast
                                    174 ; genAssign
      00819E 90 5F            [ 1]  175 	clrw	y
                                    176 ; genIPush
      0081A0 89               [ 2]  177 	pushw	x
      0081A1 90 89            [ 2]  178 	pushw	y
                                    179 ; genIPush
      0081A3 4B 00            [ 1]  180 	push	#0x00
      0081A5 4B 24            [ 1]  181 	push	#0x24
      0081A7 4B F4            [ 1]  182 	push	#0xf4
      0081A9 4B 00            [ 1]  183 	push	#0x00
                                    184 ; genCall
      0081AB CD 86 B6         [ 4]  185 	call	__mullong
      0081AE 5B 08            [ 2]  186 	addw	sp, #8
                                    187 ; genCast
                                    188 ; genAssign
                                    189 ; genIPush
      0081B0 4B 40            [ 1]  190 	push	#0x40
      0081B2 4B 42            [ 1]  191 	push	#0x42
      0081B4 4B 0F            [ 1]  192 	push	#0x0f
      0081B6 4B 00            [ 1]  193 	push	#0x00
                                    194 ; genIPush
      0081B8 89               [ 2]  195 	pushw	x
      0081B9 90 89            [ 2]  196 	pushw	y
                                    197 ; genCall
      0081BB CD 84 9C         [ 4]  198 	call	__divulong
      0081BE 5B 08            [ 2]  199 	addw	sp, #8
                                    200 ; genRightShiftLiteral
      0081C0 90 54            [ 2]  201 	srlw	y
      0081C2 56               [ 2]  202 	rrcw	x
      0081C3 90 54            [ 2]  203 	srlw	y
      0081C5 56               [ 2]  204 	rrcw	x
      0081C6 90 54            [ 2]  205 	srlw	y
      0081C8 56               [ 2]  206 	rrcw	x
                                    207 ; genCast
                                    208 ; genAssign
                                    209 ; genPlus
      0081C9 5C               [ 1]  210 	incw	x
                                    211 ;	inc/delay.h: 29: __asm__("nop\n nop\n"); 
                                    212 ;	genInline
      0081CA 9D               [ 1]  213 	nop
      0081CB 9D               [ 1]  214 	nop
                                    215 ;	inc/delay.h: 30: do { 		// ASM: ldw X, #tick; lab$: decw X; tnzw X; jrne lab$
                                    216 ; genAssign
                                    217 ; genLabel
      0081CC                        218 00101$:
                                    219 ;	inc/delay.h: 31: __ticks--;//      2c;                 1c;     2c    ; 1/2c   
                                    220 ; genMinus
      0081CC 5A               [ 2]  221 	decw	x
                                    222 ;	inc/delay.h: 32: } while ( __ticks );
                                    223 ; genIfx
      0081CD 5D               [ 2]  224 	tnzw	x
      0081CE 27 03            [ 1]  225 	jreq	00122$
      0081D0 CC 81 CC         [ 2]  226 	jp	00101$
      0081D3                        227 00122$:
                                    228 ;	inc/delay.h: 33: __asm__("nop\n");
                                    229 ;	genInline
      0081D3 9D               [ 1]  230 	nop
                                    231 ;	inc/delay.h: 46: _delay_cycl( (unsigned short)( T_COUNT(__us) ));
                                    232 ; genLabel
      0081D4                        233 00105$:
                                    234 ;	inc/delay.h: 47: }
                                    235 ; genEndFunction
      0081D4 81               [ 4]  236 	ret
                                    237 ;	./src/main.c: 23: void init(void)
                                    238 ; genLabel
                                    239 ;	-----------------------------------------
                                    240 ;	 function init
                                    241 ;	-----------------------------------------
                                    242 ;	Register assignment is optimal.
                                    243 ;	Stack space usage: 0 bytes.
      0081D5                        244 _init:
                                    245 ;	./src/main.c: 25: CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1);      // taktovani MCU na 16MHz
                                    246 ; genSend
      0081D5 4F               [ 1]  247 	clr	a
                                    248 ; genCall
      0081D6 CD 85 93         [ 4]  249 	call	_CLK_HSIPrescalerConfig
                                    250 ;	./src/main.c: 26: init_milis();
                                    251 ; genCall
      0081D9 CD 82 BA         [ 4]  252 	call	_init_milis
                                    253 ;	./src/main.c: 27: init_uart1();
                                    254 ; genCall
      0081DC CD 83 0E         [ 4]  255 	call	_init_uart1
                                    256 ;	./src/main.c: 29: GPIO_Init(TRIG_PORT, TRIG_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
                                    257 ; genIPush
      0081DF 4B C0            [ 1]  258 	push	#0xc0
                                    259 ; genSend
      0081E1 A6 40            [ 1]  260 	ld	a, #0x40
                                    261 ; genSend
      0081E3 AE 50 05         [ 2]  262 	ldw	x, #0x5005
                                    263 ; genCall
      0081E6 CD 83 53         [ 4]  264 	call	_GPIO_Init
                                    265 ;	./src/main.c: 30: GPIO_Init(ECHO_PORT, ECHO_PIN, GPIO_MODE_IN_FL_NO_IT);
                                    266 ; genIPush
      0081E9 4B 00            [ 1]  267 	push	#0x00
                                    268 ; genSend
      0081EB A6 10            [ 1]  269 	ld	a, #0x10
                                    270 ; genSend
      0081ED AE 50 0F         [ 2]  271 	ldw	x, #0x500f
                                    272 ; genCall
      0081F0 CD 83 53         [ 4]  273 	call	_GPIO_Init
                                    274 ;	./src/main.c: 32: TIM2_TimeBaseInit(TIM2_PRESCALER_16, 0xFFFF);   //TIM2 číta po 1us
                                    275 ; genSend
      0081F3 5F               [ 1]  276 	clrw	x
      0081F4 5A               [ 2]  277 	decw	x
                                    278 ; genSend
      0081F5 A6 04            [ 1]  279 	ld	a, #0x04
                                    280 ; genCall
      0081F7 CD 86 95         [ 4]  281 	call	_TIM2_TimeBaseInit
                                    282 ;	./src/main.c: 33: TIM2_Cmd(ENABLE);
                                    283 ; genSend
      0081FA A6 01            [ 1]  284 	ld	a, #0x01
                                    285 ; genCall
      0081FC CC 85 30         [ 2]  286 	jp	_TIM2_Cmd
                                    287 ; genLabel
      0081FF                        288 00101$:
                                    289 ;	./src/main.c: 34: }
                                    290 ; genEndFunction
      0081FF 81               [ 4]  291 	ret
                                    292 ;	./src/main.c: 37: int main(void)
                                    293 ; genLabel
                                    294 ;	-----------------------------------------
                                    295 ;	 function main
                                    296 ;	-----------------------------------------
                                    297 ;	Register assignment might be sub-optimal.
                                    298 ;	Stack space usage: 12 bytes.
      008200                        299 _main:
      008200 52 0C            [ 2]  300 	sub	sp, #12
                                    301 ;	./src/main.c: 40: uint32_t time = 0;
                                    302 ; genAssign
      008202 5F               [ 1]  303 	clrw	x
      008203 1F 07            [ 2]  304 	ldw	(0x07, sp), x
      008205 1F 05            [ 2]  305 	ldw	(0x05, sp), x
                                    306 ;	./src/main.c: 45: init();
                                    307 ; genCall
      008207 CD 81 D5         [ 4]  308 	call	_init
                                    309 ;	./src/main.c: 47: while (1) {
                                    310 ; genLabel
      00820A                        311 00110$:
                                    312 ;	./src/main.c: 48: if (milis() - time > 1000 ) {
                                    313 ; genCall
      00820A CD 82 9A         [ 4]  314 	call	_milis
      00820D 1F 03            [ 2]  315 	ldw	(0x03, sp), x
      00820F 17 01            [ 2]  316 	ldw	(0x01, sp), y
                                    317 ; genMinus
      008211 1E 03            [ 2]  318 	ldw	x, (0x03, sp)
      008213 72 F0 07         [ 2]  319 	subw	x, (0x07, sp)
      008216 1F 0B            [ 2]  320 	ldw	(0x0b, sp), x
      008218 7B 02            [ 1]  321 	ld	a, (0x02, sp)
      00821A 12 06            [ 1]  322 	sbc	a, (0x06, sp)
      00821C 6B 0A            [ 1]  323 	ld	(0x0a, sp), a
      00821E 7B 01            [ 1]  324 	ld	a, (0x01, sp)
      008220 12 05            [ 1]  325 	sbc	a, (0x05, sp)
      008222 6B 09            [ 1]  326 	ld	(0x09, sp), a
                                    327 ; genCmp
                                    328 ; genCmpTnz
      008224 AE 03 E8         [ 2]  329 	ldw	x, #0x03e8
      008227 13 0B            [ 2]  330 	cpw	x, (0x0b, sp)
      008229 4F               [ 1]  331 	clr	a
      00822A 12 0A            [ 1]  332 	sbc	a, (0x0a, sp)
      00822C 4F               [ 1]  333 	clr	a
      00822D 12 09            [ 1]  334 	sbc	a, (0x09, sp)
      00822F 25 03            [ 1]  335 	jrc	00156$
      008231 CC 82 0A         [ 2]  336 	jp	00110$
      008234                        337 00156$:
                                    338 ; skipping generated iCode
                                    339 ;	./src/main.c: 49: time = milis();
                                    340 ; genCall
      008234 CD 82 9A         [ 4]  341 	call	_milis
      008237 1F 07            [ 2]  342 	ldw	(0x07, sp), x
      008239 17 05            [ 2]  343 	ldw	(0x05, sp), y
                                    344 ;	./src/main.c: 52: HIGH(TRIG);
                                    345 ; genSend
      00823B A6 40            [ 1]  346 	ld	a, #0x40
                                    347 ; genSend
      00823D AE 50 05         [ 2]  348 	ldw	x, #0x5005
                                    349 ; genCall
      008240 CD 86 A1         [ 4]  350 	call	_GPIO_WriteHigh
                                    351 ;	./src/main.c: 53: delay_us(12);
                                    352 ; genSend
      008243 A6 0C            [ 1]  353 	ld	a, #0x0c
                                    354 ; genCall
      008245 CD 81 0E         [ 4]  355 	call	_delay_us
                                    356 ;	./src/main.c: 54: LOW(TRIG);
                                    357 ; genSend
      008248 A6 40            [ 1]  358 	ld	a, #0x40
                                    359 ; genSend
      00824A AE 50 05         [ 2]  360 	ldw	x, #0x5005
                                    361 ; genCall
      00824D CD 85 24         [ 4]  362 	call	_GPIO_WriteLow
                                    363 ;	./src/main.c: 57: while (READ(ECHO) == 0);
                                    364 ; genLabel
      008250                        365 00101$:
                                    366 ; genSend
      008250 A6 10            [ 1]  367 	ld	a, #0x10
                                    368 ; genSend
      008252 AE 50 0F         [ 2]  369 	ldw	x, #0x500f
                                    370 ; genCall
      008255 CD 84 8F         [ 4]  371 	call	_GPIO_ReadInputPin
                                    372 ; genIfx
      008258 4D               [ 1]  373 	tnz	a
      008259 26 03            [ 1]  374 	jrne	00157$
      00825B CC 82 50         [ 2]  375 	jp	00101$
      00825E                        376 00157$:
                                    377 ;	./src/main.c: 58: time_rise = TIM2_GetCounter();
                                    378 ; genCall
      00825E CD 84 7A         [ 4]  379 	call	_TIM2_GetCounter
      008261 1F 09            [ 2]  380 	ldw	(0x09, sp), x
                                    381 ;	./src/main.c: 61: while (READ(ECHO) == 1);
                                    382 ; genLabel
      008263                        383 00104$:
                                    384 ; genSend
      008263 A6 10            [ 1]  385 	ld	a, #0x10
                                    386 ; genSend
      008265 AE 50 0F         [ 2]  387 	ldw	x, #0x500f
                                    388 ; genCall
      008268 CD 84 8F         [ 4]  389 	call	_GPIO_ReadInputPin
                                    390 ; genIfx
      00826B 4D               [ 1]  391 	tnz	a
      00826C 27 03            [ 1]  392 	jreq	00158$
      00826E CC 82 63         [ 2]  393 	jp	00104$
      008271                        394 00158$:
                                    395 ;	./src/main.c: 62: time_fall = TIM2_GetCounter();
                                    396 ; genCall
      008271 CD 84 7A         [ 4]  397 	call	_TIM2_GetCounter
                                    398 ;	./src/main.c: 64: time_echo = time_fall - time_rise;
                                    399 ; genMinus
      008274 72 F0 09         [ 2]  400 	subw	x, (0x09, sp)
      008277 1F 0B            [ 2]  401 	ldw	(0x0b, sp), x
                                    402 ;	./src/main.c: 66: printf("cas: %u; vzdalenost: %u mm\n", time_echo, (uint16_t) 343L * time_echo /2000);
                                    403 ; genIPush
      008279 1E 0B            [ 2]  404 	ldw	x, (0x0b, sp)
      00827B 89               [ 2]  405 	pushw	x
                                    406 ; genSend
      00827C AE 01 57         [ 2]  407 	ldw	x, #0x0157
                                    408 ; genCall
      00827F CD 84 5D         [ 4]  409 	call	__mulint
                                    410 ; genCast
                                    411 ; genAssign
                                    412 ; genDivMod
      008282 90 AE 07 D0      [ 2]  413 	ldw	y, #0x07d0
      008286 65               [ 2]  414 	divw	x, y
                                    415 ; skipping iCode since result will be rematerialized
                                    416 ; skipping iCode since result will be rematerialized
                                    417 ; genIPush
      008287 89               [ 2]  418 	pushw	x
                                    419 ; genIPush
      008288 1E 0D            [ 2]  420 	ldw	x, (0x0d, sp)
      00828A 89               [ 2]  421 	pushw	x
                                    422 ; genIPush
      00828B 4B 95            [ 1]  423 	push	#<(___str_0+0)
      00828D 4B 80            [ 1]  424 	push	#((___str_0+0) >> 8)
                                    425 ; genCall
      00828F CD 85 82         [ 4]  426 	call	_printf
      008292 5B 06            [ 2]  427 	addw	sp, #6
                                    428 ; genGoto
      008294 CC 82 0A         [ 2]  429 	jp	00110$
                                    430 ; genLabel
      008297                        431 00112$:
                                    432 ;	./src/main.c: 69: }
                                    433 ; genEndFunction
      008297 5B 0C            [ 2]  434 	addw	sp, #12
      008299 81               [ 4]  435 	ret
                                    436 	.area CODE
                                    437 	.area CONST
                                    438 	.area CONST
      008095                        439 ___str_0:
      008095 63 61 73 3A 20 25 75   440 	.ascii "cas: %u; vzdalenost: %u mm"
             3B 20 76 7A 64 61 6C
             65 6E 6F 73 74 3A 20
             25 75 20 6D 6D
      0080AF 0A                     441 	.db 0x0a
      0080B0 00                     442 	.db 0x00
                                    443 	.area CODE
                                    444 	.area INITIALIZER
                                    445 	.area CABS (ABS)

                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module uart1
                                      6 	.optsdcc -mstm8
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _UART1_GetFlagStatus
                                     12 	.globl _UART1_SendData8
                                     13 	.globl _UART1_ReceiveData8
                                     14 	.globl _UART1_Cmd
                                     15 	.globl _UART1_Init
                                     16 	.globl _UART1_DeInit
                                     17 	.globl _init_uart1
                                     18 	.globl _putchar
                                     19 	.globl _getchar
                                     20 ;--------------------------------------------------------
                                     21 ; ram data
                                     22 ;--------------------------------------------------------
                                     23 	.area DATA
                                     24 ;--------------------------------------------------------
                                     25 ; ram data
                                     26 ;--------------------------------------------------------
                                     27 	.area INITIALIZED
                                     28 ;--------------------------------------------------------
                                     29 ; absolute external ram data
                                     30 ;--------------------------------------------------------
                                     31 	.area DABS (ABS)
                                     32 
                                     33 ; default segment ordering for linker
                                     34 	.area HOME
                                     35 	.area GSINIT
                                     36 	.area GSFINAL
                                     37 	.area CONST
                                     38 	.area INITIALIZER
                                     39 	.area CODE
                                     40 
                                     41 ;--------------------------------------------------------
                                     42 ; global & static initialisations
                                     43 ;--------------------------------------------------------
                                     44 	.area HOME
                                     45 	.area GSINIT
                                     46 	.area GSFINAL
                                     47 	.area GSINIT
                                     48 ;--------------------------------------------------------
                                     49 ; Home
                                     50 ;--------------------------------------------------------
                                     51 	.area HOME
                                     52 	.area HOME
                                     53 ;--------------------------------------------------------
                                     54 ; code
                                     55 ;--------------------------------------------------------
                                     56 	.area CODE
                                     57 ;	./src/uart1.c: 13: void init_uart1(void)
                                     58 ; genLabel
                                     59 ;	-----------------------------------------
                                     60 ;	 function init_uart1
                                     61 ;	-----------------------------------------
                                     62 ;	Register assignment is optimal.
                                     63 ;	Stack space usage: 0 bytes.
      00830E                         64 _init_uart1:
                                     65 ;	./src/uart1.c: 15: UART1_DeInit();
                                     66 ; genCall
      00830E CD 84 F9         [ 4]   67 	call	_UART1_DeInit
                                     68 ;	./src/uart1.c: 17: UART1_Init((uint32_t) 115200,       // - BaudRate = 115200 baud  
                                     69 ; genIPush
      008311 4B 0C            [ 1]   70 	push	#0x0c
                                     71 ; genIPush
      008313 4B 80            [ 1]   72 	push	#0x80
                                     73 ; genIPush
      008315 4B 00            [ 1]   74 	push	#0x00
                                     75 ; genIPush
      008317 4B 00            [ 1]   76 	push	#0x00
                                     77 ; genIPush
      008319 4B 00            [ 1]   78 	push	#0x00
                                     79 ; genIPush
      00831B 4B 00            [ 1]   80 	push	#0x00
      00831D 4B C2            [ 1]   81 	push	#0xc2
      00831F 4B 01            [ 1]   82 	push	#0x01
      008321 4B 00            [ 1]   83 	push	#0x00
                                     84 ; genCall
      008323 CD 87 53         [ 4]   85 	call	_UART1_Init
                                     86 ;	./src/uart1.c: 24: UART1_Cmd(ENABLE);
                                     87 ; genSend
      008326 A6 01            [ 1]   88 	ld	a, #0x01
                                     89 ; genCall
      008328 CC 87 37         [ 2]   90 	jp	_UART1_Cmd
                                     91 ; genLabel
      00832B                         92 00101$:
                                     93 ;	./src/uart1.c: 26: }
                                     94 ; genEndFunction
      00832B 81               [ 4]   95 	ret
                                     96 ;	./src/uart1.c: 29: PUTCHAR_PROTOTYPE {
                                     97 ; genLabel
                                     98 ;	-----------------------------------------
                                     99 ;	 function putchar
                                    100 ;	-----------------------------------------
                                    101 ;	Register assignment is optimal.
                                    102 ;	Stack space usage: 0 bytes.
      00832C                        103 _putchar:
                                    104 ; genReceive
                                    105 ;	./src/uart1.c: 31: UART1_SendData8(c);
                                    106 ; genCast
                                    107 ; genAssign
      00832C 9F               [ 1]  108 	ld	a, xl
                                    109 ; genSend
      00832D 89               [ 2]  110 	pushw	x
                                    111 ; genCall
      00832E CD 84 F5         [ 4]  112 	call	_UART1_SendData8
      008331 85               [ 2]  113 	popw	x
                                    114 ;	./src/uart1.c: 33: while (UART1_GetFlagStatus(UART1_FLAG_TXE) == RESET){
                                    115 ; genLabel
      008332                        116 00101$:
                                    117 ; genSend
      008332 89               [ 2]  118 	pushw	x
      008333 AE 00 80         [ 2]  119 	ldw	x, #0x0080
                                    120 ; genCall
      008336 CD 83 DD         [ 4]  121 	call	_UART1_GetFlagStatus
      008339 85               [ 2]  122 	popw	x
                                    123 ; genIfx
      00833A 4D               [ 1]  124 	tnz	a
      00833B 26 03            [ 1]  125 	jrne	00120$
      00833D CC 83 32         [ 2]  126 	jp	00101$
      008340                        127 00120$:
                                    128 ;	./src/uart1.c: 36: return (c);
                                    129 ; genReturn
                                    130 ; genLabel
      008340                        131 00104$:
                                    132 ;	./src/uart1.c: 37: }
                                    133 ; genEndFunction
      008340 81               [ 4]  134 	ret
                                    135 ;	./src/uart1.c: 44: GETCHAR_PROTOTYPE {
                                    136 ; genLabel
                                    137 ;	-----------------------------------------
                                    138 ;	 function getchar
                                    139 ;	-----------------------------------------
                                    140 ;	Register assignment is optimal.
                                    141 ;	Stack space usage: 0 bytes.
      008341                        142 _getchar:
                                    143 ;	./src/uart1.c: 51: while (UART1_GetFlagStatus(UART1_FLAG_RXNE) == RESET) {
                                    144 ; genLabel
      008341                        145 00101$:
                                    146 ; genSend
      008341 AE 00 20         [ 2]  147 	ldw	x, #0x0020
                                    148 ; genCall
      008344 CD 83 DD         [ 4]  149 	call	_UART1_GetFlagStatus
                                    150 ; genIfx
      008347 4D               [ 1]  151 	tnz	a
      008348 26 03            [ 1]  152 	jrne	00120$
      00834A CC 83 41         [ 2]  153 	jp	00101$
      00834D                        154 00120$:
                                    155 ;	./src/uart1.c: 54: c = UART1_ReceiveData8();
                                    156 ; genCall
      00834D CD 84 8B         [ 4]  157 	call	_UART1_ReceiveData8
                                    158 ; genCast
                                    159 ; genAssign
      008350 5F               [ 1]  160 	clrw	x
                                    161 ;	./src/uart1.c: 55: return (c);
                                    162 ; genReturn
      008351 97               [ 1]  163 	ld	xl, a
                                    164 ; genLabel
      008352                        165 00104$:
                                    166 ;	./src/uart1.c: 56: }
                                    167 ; genEndFunction
      008352 81               [ 4]  168 	ret
                                    169 	.area CODE
                                    170 	.area CONST
                                    171 	.area INITIALIZER
                                    172 	.area CABS (ABS)

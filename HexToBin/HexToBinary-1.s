.data
nameString:	.ASCIZ "Vivek Billa - CIST 039"
hex1:		.WORD 0x12345678
hex2:		.WORD 0xFEDCBA98
hex3:		.WORD 0x01010101
hex4:		.WORD 0x6db6db6d
hex5:		.WORD 0xFFFFFFFF
hex6:		.WORD 0x00000000
hexStr:		.ASCIZ "Hex:\t%#010x\tBinary:\t"

.TEXT
.GLOBAL main
.FUNC main

main:
		SUB		SP, SP, #20
		STR		R7,[SP, #16]
		STR		R6,[SP, #12]
		STR		R5,[SP, #8]
		STR		R4,[SP, #4]
		STR		LR,[SP, #0]
		
		LDR		R0, = nameString
		BL		puts
		LDR		R6, =hex1
		MOV		R4, #0

OUTERLOOP:
		MOV		R0, #'\n'
		BL		putchar
		LDR		R7, [R6, R4, LSL #2]
		MOV		R1, R7
		LDR		R0, =hexStr
		BL		printf
		MOV		R5, #0
		
INNERLOOP:

		LSLS	R7, R7, #1
		BCS		PRINT_A_ONE
		MOV		R0, #'0'
		BL		putchar
		B		NEXT
PRINT_A_ONE:
		MOV		R0, #'1'
		BL		putchar

NEXT:
		ADD		R5, #1
		CMP		R5, #31
		BLE		INNERLOOP
		
INNEREND:

		ADD		R4, #1
		CMP		R4, #5
		BLE		OUTERLOOP
			
OUTEREND:
	
		LDR 	LR, [SP, #0]
		LDR 	R4, [SP, #4]
		LDR 	R5, [SP, #8]
		LDR 	R6, [SP, #12]
		LDR		R7, [SP, #16]
		ADD		SP, SP, #20
		
		MOV		R0, #0
		BX		LR

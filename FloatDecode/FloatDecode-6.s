.data
nameString:	.ASCIZ "Vivek Billa - CIST 039"
			.balign 8
fltInput:	.SKIP 4
			.balign 8
fltFMT:		.string "%f"
askString:	.ASCIZ "\n\nEnter the single precision floation point value (0 to exit):"
string1:	.ASCIZ "The initial value is:\t	"
string2:	.ASCIZ "\nThe value squared is:\t	"
string3:	.ASCIZ "\nThe root of the value is:	"
plus:		.ASCIZ "+1."
minus:		.ASCIZ "-1."
exponent:	.ASCIZ " E%d"

.TEXT
.GLOBAL main
.FUNC main

main:
		STMDB	SP!, {R4, LR}
		VSTMDB	SP!, {S16}
		
		
		
		LDR		R0, =nameString
		BL		printf
LOOP1:
		LDR		R0, =askString
		BL		printf
		
		LDR		R1, =fltInput
		LDR		R0, =fltFMT
		BL		scanf
		LDR		R4, =fltInput
		VLDR.32	S16, [R4]
		
		VMOV	R0, S16
		CMP		R0, #0
		BEQ		DONE
		
		LDR		R0, =string1
		BL		printf
		VMOV	R0, S16
		BL		PRINTNUM

		LDR		R0, =string2
		BL		printf
		VMUL.F32	S1, S16, S16
		VMOV	R0, S1
		BL		PRINTNUM
		
		VMOV	R0, S16
		CMP		R0, #0
		BMI		LOOP1
		LDR		R0, =string3
		BL		printf
		VSQRT.F32	S16, S16
		VMOV	R0, S16
		BL		PRINTNUM
		B		LOOP1
DONE:
		VLDMIA	SP!, {S16}
		LDMIA	SP!, {R4, LR}
		MOV		R0, #0
		BX		LR
PRINTNUM:
	/*
	Prints a floating point number in scientific notation

	Input: Parameters
		R0	Floating point bits
	
	Output: Return Values:
		None
	*/
		STMDB	SP!, {R4, R5, R6, LR}
		
		MOVS	R4, R0
		BMI		PRINT_MINUS
		LDR		R0, =plus
		BL		printf
		B		PRINT_BINARY
		
PRINT_MINUS:
		LDR		R0, =minus
		BL		printf

PRINT_BINARY:
		LSL		R5, R4, #9
		MOV		R6, #0
		
LOOP:
		LSLS	R5, R5, #1
		BCS		PRINT_A_ONE
		MOV		R0, #'0'
		BL		putchar
		B		NEXT
PRINT_A_ONE:
		MOV		R0, #'1'
		BL		putchar

NEXT:
		ADD		R6, #1
		CMP		R6, #22
		BLE		LOOP
			
END:
		LSL		R1, R4, #1
		LSR		R1, R1, #24
		SUB		R1, R1, #127
		LDR		R0, =exponent
		BL		printf
		
		LDMIA	SP!, {R4, R5, R6, LR}
		BX		LR

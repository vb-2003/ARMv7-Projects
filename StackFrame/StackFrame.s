.data

nameString:	.ASCIZ "Vivek Billa - CIST 039"
			.balign 8
int1:		.SKIP 4
int2:		.SKIP 4
int3:		.SKIP 4
int4:		.SKIP 4
int5:		.SKIP 4
int6:		.SKIP 4
			.balign 8
intFMT:		.string "%d"
askString1:	.ASCIZ "\n\nEnter integer #1 (0 to exit):\t"
askString2:	.ASCIZ "Enter integer #2:\t\t"
askString3:	.ASCIZ "Enter integer #3:\t\t"
askString4:	.ASCIZ "Enter integer #4:\t\t"
askString5:	.ASCIZ "Enter integer #5:\t\t"
askString6:	.ASCIZ "Enter integer #6:\t\t"
string:		.ASCIZ "\nThe result is: %d"


.TEXT
.GLOBAL main
.FUNC main

main:
		STMDB	SP!, {FP, LR}
		MOV		FP, SP

		LDR		R0, =nameString
		BL		printf
		
LOOP:
LDR		R0, =askString1
		BL		printf
		LDR		R1, =int1
		LDR		R0, =intFMT
		BL		scanf
		LDR		R12, =int1
		LDR		R0, [R12]
		CMP		R0, #0
		BEQ		DONE
		
		LDR		R0, =askString2
		BL		printf
		
		LDR		R1, =int2
		LDR		R0, =intFMT
		BL		scanf
			
		LDR		R0, =askString3
		BL		printf
		
		LDR		R1, =int3
		LDR		R0, =intFMT
		BL		scanf
		
		LDR		R0, =askString4
		BL		printf
		
		LDR		R1, =int4
		LDR		R0, =intFMT
		BL		scanf
		
		LDR		R0, =askString5
		BL		printf
		
		LDR		R1, =int5
		LDR		R0, =intFMT
		BL		scanf
		
		LDR		R0, =askString6
		BL		printf
		
		LDR		R1, =int6
		LDR		R0, =intFMT
		BL		scanf
		
		LDR		R12, =int1
		LDR		R0, [R12, #16]
		LDR		R1, [R12, #20]
		SUB		SP, SP, #8
		STR		R0, [SP, #0]
		STR		R1, [SP, #4]
		LDR		R0, [R12]
		LDR		R1, [R12, #4]
		LDR		R2, [R12, #8]
		LDR		R3, [R12, #12]
		BL		ADD5SUB1
		ADD		SP, SP, #8
		MOV		R1, R0
		LDR		R0, =string
		BL		printf
		B		LOOP
DONE:
		LDMIA	SP!, {FP, LR}
		MOV		R0, #0
		BX		LR

ADD5SUB1:
		
		/*
		Calculates and returns int1+int2+int3+int4+int5-int6
		Inputs: R0:int1, R1:int2, R2:int3, R3:int4, [FP, #8]:int5, [FP, #12]:int6
		Outputs: R0:int1+int2+int3+int4+int5-int6
		*/
		
		STMDB	SP!, {FP, LR}
		MOV		FP, SP
		
		ADD		R0, R0, R1
		ADD		R2, R2, R3
		ADD		R0, R0, R2
		LDR		R1, [FP,#8]
		ADD		R0, R0, R1
		LDR		R1, [FP, #12]
		SUB		R0, R0, R1
		
		LDMIA	SP!, {FP, LR}
		BX		LR

.data
tempRet:		.WORD 1
tempR4:			.WORD 1

nameString:		.ASCIZ "Vivek Billa - CIST 039"
labelString:	.ASCIZ "\nNumber\t Squared"
printStr:		.ASCIZ "%d\t %d\n"

.TEXT
.GLOBAL main
.FUNC main

main:
		LDR		R12, = tempRet
		STR		LR, [R12]
		LDR		R12, = tempR4
		STR		R4, [R12]
		
		
		LDR		R0, = nameString
		BL		puts
		LDR		R0, = labelString
		BL		puts
		MOV		R4, #0
LOOP:
		MOV		R1, R4
		MUL		R2, R4, R4
		LDR		R0, =printStr
		BL		printf
		ADD		R4, R4, #1
		CMP		R4, #99
		BLE		LOOP
		
END:
		
		LDR		R12, = tempRet
		LDR		LR, [R12]
		LDR		R12, = tempR4
		LDR		R4, [R12]
		
		MOV		R0, #0
		BX		LR

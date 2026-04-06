.data
tempRet:		.WORD 1

nameString:		.ASCIZ "Vivek Billa - CIST 039"
helloString:	.ASCIZ "Hello World!"

.TEXT
.GLOBAL main
.FUNC main

main:
		LDR		R12, = tempRet
		STR		LR, [R12]
		
		LDR		R0, = nameString
		BL		puts
		LDR		R0, = helloString
		BL		puts
		
		LDR		R12, = tempRet
		LDR		LR, [R12]
		
		MOV		R0, #9
		BX		LR

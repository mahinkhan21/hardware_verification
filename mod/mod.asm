//This asm computes the modular of two numbers
//Assuming R0 stores the number a and R1 stores the number n
//so in normal programming language, the goal is to compute RAM[R0]%RAM[R1]
//The result will be put to R2
//Assuming RAM[R1] is positive integer and RAM[R0] is non-negative integer
@R0
D=M
@NUM
M=D

(LOOP)
   @NUM
   D=M
   @R2
   M=D
   @R1
   D=D-M
   @END
   D;JLT
   @R1
   D=M
   @NUM
   M=M-D
   @LOOP
   0;JMP

(END)
   @END
   0;JMP

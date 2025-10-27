//Using Euclidean algorithm to find the larget common divisor of two positive integers
//Assuming RAM[R0] stores the first integer and RAM[R1] stores the second integer
//RAM[R2] stores the result
@R0
D=M
@a //memory address is 16
M=D

@R1
D=M
@b   //memory address is 17
M=D

@remainder   //memory address is 18
M=0

//swap value stored in a and b to make sure a is bigger than b
(MainLoop)
//first check if there is one number is 0, if so, return the bigger one	
	@a
	D=M
	@b
	D=D-M
	@LOOP
	D;JGE

	//a < b, check if a is 0 before swap
	@a
	D=M
	@ZERONUM_A
	D;JEQ
	@a
	D=M
	@temp       //memory address is 20
	M=D
	@b
	D=M
	@a
	M=D
	@temp
	D=M
	@b
	M=D

	//always a is bigger than b
	(LOOP)    //memory address is 19
		@b
		D=M
		@ZERONUM_B
		D;JEQ
		@a
		D=M
		@remainder
	    M=D
	    @b
	    D=D-M
	    @LOOP2
	    D;JLE
	    @b
	    D=M
	    @a
	    M=M-D
	    @LOOP
	    0;JMP

(LOOP2)
	@remainder
	D=M
	@a
	M=D
	@b
	D=M
	@R2
	M=D
	@remainder
	D=M
	@END
	D;JEQ
    @MainLoop
	0;JMP

(ZERONUM_A)
	@b
	D=M
	@R2
	M=D
	@END
	0;JMP

(ZERONUM_B)
	@a
	D=M
	@R2
	M=D
	@END
	0;JMP

(END)
   @END
   0;JMP
  
// Inputs: R0 = multiplicand, R1 = multiplier
// Output: R2 = R0 * R1

@R0
D=M
@counter
M=D         // counter = R0

@R2
M=0         // result = 0

(LOOP)
@counter
D=M
@END
D;JEQ       // if counter == 0, end loop

@R1
D=M
@R2
M=D+M       // result += R1

@counter
M=M-1       // counter--

@LOOP
0;JMP

(END)
@END
0;JMP

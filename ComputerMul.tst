// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.


load Computer.hdl,
output-file ComputerMul.out,
compare-to ComputerMul.cmp,
output-list time%S1.4.1 reset%B2.1.2 ARegister[]%D1.7.1 DRegister[]%D1.7.1 PC[]%D0.4.0 RAM16K[0]%D1.7.1 RAM16K[1]%D1.7.1 RAM16K[2]%D1.7.1;

// Put your code here

// Load a program written in the Hack machine language.
// The program computes the multiplication of RAM[0] and RAM[1] 
// and writes the result in RAM[2].

ROM32K load Mult.hack,

// first run: compute Mul(3,3)
set RAM16K[0] 3,
set RAM16K[1] 3,
output;

repeat 50 {
    tick, tock, output;
}


// reset the PC
set reset 1,
tick, tock, output;


// second run: compute Mul(5,2)
set reset 0,
set RAM16K[0] 5,
set RAM16K[1] 2,
output;

repeat 70 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// compute Mul(0,4)
set reset 0,
set RAM16K[0] 0,
set RAM16K[1] 4,
output;


repeat 30 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// compute Mul(30,2)
set reset 0,
set RAM16K[0] 30,
set RAM16K[1] 2,
output;


repeat 400 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// compute Mul(7,15)
set reset 0,
set RAM16K[0] 7,
set RAM16K[1] 15,
output;


repeat 100 {
    tick, tock, output;
}



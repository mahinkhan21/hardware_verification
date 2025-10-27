// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.


load Add.hack,
output-file Add.out,
compare-to Add.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2;

// First run (at the beginning PC=0)
repeat 20 {
  ticktock;
}
output;

// Reset the PC
set reset 1,
set RAM[0] 0,
ticktock,
output;

// Second run, to check that the PC was reset correctly.
set reset 0,
set reset 0,
repeat 12 {
    ticktock;
}
output;






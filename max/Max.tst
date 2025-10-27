// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.

load Max.hack,
output-file Max.out,
compare-to Max.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2;

set RAM[0] 1,   // Set test arguments
set RAM[1] 1,
set RAM[2] -1;  // Test that program initialized product to 0
repeat 20 {
  ticktock;
}
set RAM[0] 1,   // Restore arguments in case program used them as loop counter
set RAM[1] 1,
output;

// Write you test cases below - 

set PC 0,
set RAM[0] 30,   // Set test arguments
set RAM[1] 5,
set RAM[2] -1;  // Ensure that program initialized product to 0
repeat 50 {
  ticktock;
}
set RAM[0] 30,   // Restore arguments in case program used them as loop counter
set RAM[1] 5,
output;

set PC 0,
set RAM[0] 2,   // Set test arguments
set RAM[1] 15,
set RAM[2] -1;  // Ensure that program initialized product to 0
repeat 50 {
  ticktock;
}
set RAM[0] 2,   // Restore arguments in case program used them as loop counter
set RAM[1] 15,
output;

set PC 0,
set RAM[0] 4,   // Set test arguments
set RAM[1] 6,
set RAM[2] -1;  // Ensure that program initialized product to 0
repeat 50 {
  ticktock;
}
set RAM[0] 4,   // Restore arguments in case program used them as loop counter
set RAM[1] 6,
output;

set PC 0,
set RAM[0] 13,   // Set test arguments
set RAM[1] 12,
set RAM[2] -1;  // Ensure that program initialized product to 0
repeat 50 {
  ticktock;
}
set RAM[0] 13,   // Restore arguments in case program used them as loop counter
set RAM[1] 12,
output;


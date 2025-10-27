// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.


// Put your code here

load Rect.hack,
output-file Rect.out,
compare-to Rect.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2;

set RAM[0] 8,   // Set test arguments
repeat 20 {
  ticktock;
}
set RAM[0] 8,   // Restore arguments in case program used them as loop counter
output;

set RAM[0] 16,   // Set test arguments
repeat 50 {
  ticktock;
}
set RAM[0] 16,   // Restore arguments in case program used them as loop counter
output;


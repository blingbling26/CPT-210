         ;       Task 2:
         ;       Convert the integer stored in 'num' into 32-bit IEEE 754 floating point format.
         ;       Make sure both positive and negative numbers are properly converted.
         ;       ***IMPORTANT: Store your result in 'res'
         ;
         ;       Hint: a number multiplied by or divided by 2 can be achieved using shift operations.
         ;       Code correctness, efficiency, clarity and simplicity are all examined in this task.
         ;
num      DCD     0xF0100080 ; Integer to be converted
res      FILL    4 ; Location to store the result

         adr     r0,num ; Load the address of 'num' into r0
         ldr     r1,[r0] ; Load the integer value from memory into r1

         ;       Check if the number is negative
         and     r2,r1,#0x80000000
         cmp     r1,#0
         blt     negative ; Branch to 'negative' if negative
         b       positive ; Branch to 'positive' if positive

negative rsb     r3,r1,#0 ; Take the absolute value of the negative number
         b       copy ; Branch to 'copy'

positive mov     r3,r1 ; Copy the positive number to r3

copy     mov     r4,r3 ; Copy the value of r3 to r4 for manipulation

loop     ;       Loop to find the position of the most significant bit
         cmp     r4,#1 ; Check if r4 is equal to 1
         beq     mantissa ; If so, branch to 'mantissa'
         lsr     r4,r4,#1 ; Shift right to find the most significant bit
         cmp     r5,#0 ; Check if r5 (counter) is zero
         add     r5,r5,#1 ; Increment the counter
         b       loop ; Repeat the loop

mantissa rsb     r6,r5,#32 ; Calculate how many bits need to be shifted
         mov     r7,r3 ; Copy the value of r3 to r7 for manipulation
         lsl     r7,r7,r6 ; Shift left by the number of bits left
         lsr     r7,r7,#9 ; Shift right by 9 bits to get the mantissa

         add     r8,r5,#127 ; Add 127 to the counter to get the exponent
         lsl     r8,r8,#23 ; Shift left to position the exponent

         orr     r10,r10,r2 ; Add the sign bit
         orr     r10,r10,r8 ; Add the exponent
         orr     r10,r10,r7 ; Add the mantissa

store    ;       Store the result in 'res'
         adr     r11,res ; Load the address of 'res' into r11
         str     r10,[r11] ; Store the result in 'res'



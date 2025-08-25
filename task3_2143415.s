               ;       Task 3:
               ;       Reverse the order of the bits with even index numbers in "mydata".
               ;       Assume that:
               ;       1. "mydata" is always 32 bits long.
               ;       2. In this question, we treat the most significant bit as 0th bit.
               ;       3. The most significant bit has an even index number (0).
               ;
               ;       Your program should make sure that bits with odd index numbers are not affected.
               ;
               ;       ***IMPORTANT: Reversed result should be stored back to "mydata".
               ;
               ;       Example:
               ;       -----------------------------------------------------------------------------------
               ;       bit index: 0 1 2 3 4 5 6 7 8 9 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2 2 2 3 3
               ;       0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
               ;       0xF0100080 [ 1 1 1 1 0 0 0 0 | 0 0 0 1 0 0 0 0 | 0 0 0 0 0 0 0 0 | 1 0 0 0 0 0 0 0 ]
               ;
               ;       even bits [ 1 _ 1 _ 0 _ 0 _ | 0 _ 0 _ 0 _ 0 _ | 0 _ 0 _ 0 _ 0 _ | 1 _ 0 _ 0 _ 0 _ ]
               ;       reversed [ 0 _ 0 _ 0 _ 1 _ | 0 _ 0 _ 0 _ 0 _ | 0 _ 0 _ 0 _ 0 _ | 0 _ 0 _ 1 _ 1 _ ]
               ;
               ;       odd bits [ _ 1 _ 1 _ 0 _ 0 | _ 0 _ 1 _ 0 _ 0 | _ 0 _ 0 _ 0 _ 0 | _ 0 _ 0 _ 0 _ 0 ]
               ;
               ;       Expected final result:
               ;       0x5210000A [ 0 1 0 1 0 0 1 0 | 0 0 0 1 0 0 0 0 | 0 0 0 0 0 0 0 0 | 0 0 0 0 1 0 1 0 ]
               ;
               ;       bit index: 0 1 2 3 4 5 6 7 8 9 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2 2 2 3 3
               ;       0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
               ;
               ;       Code correctness, efficiency, clarity and simplicity are all examined in this task.
               ;       Task 3: Reverse the order of the bits with even index numbers in "mydata".
               ;       Assume that:
               ;       1. "mydata" is always 32 bits long.
               ;       2. In this question, we treat the most significant bit as 0th bit.
               ;       3. The most significant bit has an even index number (0).
               ;
               ;       Your program should make sure that bits with odd index numbers are not affected.
               ;
               ;       ***IMPORTANT: Reversed result should be stored back to "mydata".
               ;
               ;       Example:
               ;       -----------------------------------------------------------------------------------
               ;       bit index: 0 1 2 3 4 5 6 7 8 9 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2 2 2 3 3
               ;       0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
               ;       0xF0100080 [ 1 1 1 1 0 0 0 0 | 0 0 0 1 0 0 0 0 | 0 0 0 0 0 0 0 0 | 1 0 0 0 0 0 0 0 ]
               ;
               ;       even bits [ 1 _ 1 _ 0 _ 0 _ | 0 _ 0 _ 0 _ 0 _ | 0 _ 0 _ 0 _ 0 _ | 1 _ 0 _ 0 _ 0 _ ]
               ;       reversed [ 0 _ 0 _ 0 _ 1 _ | 0 _ 0 _ 0 _ 0 _ | 0 _ 0 _ 0 _ 0 _ | 0 _ 0 _ 1 _ 1 _ ]
               ;
               ;       odd bits [ _ 1 _ 1 _ 0 _ 0 | _ 0 _ 1 _ 0 _ 0 | _ 0 _ 0 _ 0 _ 0 | _ 0 _ 0 _ 0 _ 0 ]
               ;
               ;       Expected final result:
               ;       0x5210000A [ 0 1 0 1 0 0 1 0 | 0 0 0 1 0 0 0 0 | 0 0 0 0 0 0 0 0 | 0 0 0 0 1 0 1 0 ]
               ;
               ;       bit index: 0 1 2 3 4 5 6 7 8 9 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2 2 2 3 3
               ;       0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
               ;

mydata         DCD     0xF0100080 ; Define the integer value to be manipulated

               adr     r3, mydata ; Load the address of 'mydata' into register r3
               ldr     r4, [r3] ; Load the integer value from memory into register r4

               b       My_convert ; Branch to the My_convert subroutine
My_convert_end 

               mov     R9, r8 ; Move the value of register r8 into register R9
               add     r8, r6, R9 ; Add the values of registers r6 and R9, storing the result in r8
               adr     r1, mydata ; Load the address of 'mydata' into register r1
               str     r8, [r1] ; Store the value of register r8 back into memory at the address of 'mydata'
               b       my_end ; Branch to the my_end label

My_convert     
               mov     r1, #0 ; Initialize loop counter r1 to 0
               mov     r8, #0 ; Initialize result register r8 to 0
               mov     R10, #30 ; Initialize bit shift counter R10 to 30 (for looping through bits)

loop1          
               cmp     r1, #30 ; Compare loop counter r1 with 30
               bgt     loop1_end ; If r1 > 30, exit loop
               lsl     r7, r4, r1 ; Left shift the value in r4 by the amount specified in r1, storing result in r7
               lsr     r7, r7, #30 ; Right shift the value in r7 by 30 bits, storing result in r7
               and     r7, r7, #0x2 ; Bitwise AND operation between r7 and 0x2, storing result in r7
               lsl     r7, r7, R10 ; Left shift the value in r7 by the amount specified in R10, storing result in r7
               orr     r8, r8, r7 ; Bitwise OR operation between r8 and r7, storing result in r8
               add     r1, r1, #2 ; Increment loop counter r1 by 2
               sub     R10, R10, #2 ; Decrement bit shift counter R10 by 2
               b       loop1 ; Branch to loop1

loop1_end      
               mov     r4, r8 ; Move the value of register r8 into register r4
               mov     r1, #0 ; Reset loop counter r1 to 0
               mov     r8, #0 ; Reset result register r8 to 0

loop2          
               cmp     r1, #30 ; Compare loop counter r1 with 30
               bgt     loop2_end ; If r1 > 30, exit loop
               lsl     r7, r4, r1 ; Left shift the value in r4 by the amount specified in r1, storing result in r7
               lsr     r7, r7, #30 ; Right shift the value in r7 by 30 bits, storing result in r7
               lsl     r7, r7, r1 ; Left shift the value in r7 by the amount specified in r1, storing result in r7
               orr     r8, r8, r7 ; Bitwise OR operation between r8 and r7, storing result in r8
               add     r1, r1, #2 ; Increment loop counter r1 by 2
               b       loop2 ; Branch to loop2

loop2_end      
               mov     r6, r8 ; Move the value of register r8 into register r6
               adr     r3, mydata ; Load the address of 'mydata' into register r3
               ldr     r4, [r3] ; Load the integer value from memory into register r4
               mov     r1, #0 ; Reset loop counter r1 to 0
               mov     r8, #0 ; Reset result register r8 to 0
               mov     R10, #30 ; Reset bit shift counter R10 to 30

loop3          
               cmp     r1, #30 ; Compare loop counter r1 with 30
               bgt     My_convert_end ; If r1 > 30, exit loop
               lsl     r7, r4, r1 ; Left shift the value in r4 by the amount specified in r1, storing result in r7
               lsr     r7, r7, #30 ; Right shift the value in r7 by 30 bits, storing result in r7
               and     r7, r7, #0x1 ; Bitwise AND operation between r7 and 0x1, storing result in r7
               lsl     r7, r7, R10 ; Left shift the value in r7 by the amount specified in R10, storing result in r7
               orr     r8, r8, r7 ; Bitwise OR operation between r8 and r7, storing result in r8
               add     r1, r1, #2 ; Increment loop counter r1 by 2
               sub     R10, R10, #2 ; Decrement bit shift counter R10 by 2
               b       loop3 ; Branch to loop3

my_end         ;       End of the program

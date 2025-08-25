        ;       Task 1:
        ;
        ;       Write a program to sum up the absolute values of
        ;       negative numbers stored in "nums".
        ;       "Nums" always ends with value 0 and there will
        ;       never be any 0s in the middle.
        ;
        ;       In the example given below, the result should be:
        ;       "1 + 2 + 9 = 12"
        ;
        ;       ***IMPORTANT: Result should be stored into "abs".
        ;
        ;       Marks will be deducted if result is not saved properly.
        ;       No need to consider overflow and underflow in this task.
        ;       Code correctness, clarity and simplicity are examined in this task.

nums    DCD     -1, -2, 7, 3, -9, 0
abs     FILL    4
ENTRY   

        ;       Initialize variables
        LDR     r0, =nums ; Load address of nums
        LDR     r1, =abs ; Load address of abs
        MOV     r2, #0 ; Initialize sum to 0

sumLoop LDR     r3, [r0], #4 ; Load next number from nums
        CMP     r3, #0 ; Check if end of nums
        BEQ     sumDone ; If end, exit loop
        CMP     r3, #0 ; Check if the number is negative
        MOVGE   r3, #0 ; If not negative, set it to 0 (skip)
        RSBS    r3, r3, #0 ; Compute the absolute value
        ADD     r2, r2, r3 ; Add to sum
        B       sumLoop ; Repeat for next number

sumDone STR     r2, [r1] ; Store the result into abs
        END
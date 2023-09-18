.globl  _start
_start:
    mov sp, #0x8000         // set stack pointer to 0x8000 to insure good stack initialisation
    ldr r0, .GPFSEL4        // load GPFSEL4 to r0
    ldr r1, r0              // load GPFSEL4 value to r1
    bic r1, r1, #14680064   // set 000 to bit 23-21 (GPIO47)
    orr	r1, r1, #2097152    // set 001 to bit 23-21 to make GPIO47 output
    str r1, [r0]            // write back to GPFSEL4

    ldr	r6, .GPSET1         // load set to r6
    ldr	r5, .GPCLR1         // load clear to r5
    mov	r1, #32768          // 1 << (47-32), GPIO47

.LOOP:
    str r1, [r6]            // SET GPIO47
    bl .DELAY               // delay
    str r1, [r5]            // CLR GPIO47
    bl  .DELAY              // delay
    b	.LOOP               // go back at the begin of the loop


.DELAY:                     // for loop delay
    mov r4, #0
; .DELAYI:
;     add r4, r4, #1
;     cmp r4, #0xf00000       // control this value to change the delay
;     bne .DELAYI
;     bx  lr


.GPFSEL4:
    .word	0x20200010
.GPSET1:
    .word	0x20200020
.GPCLR1:
    .word	0x2020002C
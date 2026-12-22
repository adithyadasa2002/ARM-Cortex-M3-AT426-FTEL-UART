.syntax unified
.cpu cortex-m3
.thumb

.section .vectors, "a", %progbits
.global vectors
vectors:
    .word _stack_top
    .word reset_handler
    .word nmi_handler
    .word hardfault_handler
    .word default_handler
    .word default_handler
    .word default_handler
    .word default_handler
    .word 0
    .word 0
    .word 0
    .word 0
    .word default_handler
    .word 0
    .word 0
    .word default_handler

.section .text
.thumb_func
.global reset_handler
reset_handler:
    bl main
1:
    b 1b

.thumb_func
.global nmi_handler
nmi_handler:
.thumb_func
.global hardfault_handler
hardfault_handler:
.thumb_func
default_handler:
    b default_handler

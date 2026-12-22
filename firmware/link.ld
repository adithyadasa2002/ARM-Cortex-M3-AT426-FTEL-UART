OUTPUT_ARCH(arm)
ENTRY(reset_handler)

MEMORY
{
    ITCM (rx)  : ORIGIN = 0x00000000, LENGTH = 32K
    DTCM (rwx) : ORIGIN = 0x20000000, LENGTH = 32K
}

_stack_top = ORIGIN(DTCM) + LENGTH(DTCM);

SECTIONS
{
    .text :
    {
        KEEP(*(.vectors))
        *(.text*)
        *(.rodata*)
    } > ITCM

    .data :
    {
        *(.data*)
    } > DTCM AT > ITCM

    .bss (NOLOAD) :
    {
        *(.bss*)
        *(COMMON)
    } > DTCM

    ASSERT(SIZEOF(.data) == 0, "Startup needs data initialization")
    ASSERT(SIZEOF(.bss) == 0, "Startup needs BSS initialization")
}

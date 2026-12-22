
/* Cortex-M3 with downloaded UART IP
 * UART clock : 50 MHz
 * Baud rate  : 9600
 * Format     : 8N1
 * Oversampling: 16x
 */

#define UART_THR (*(volatile unsigned int *)0x40000000u)
#define UART_DLL (*(volatile unsigned int *)0x40000000u)
#define UART_DLM (*(volatile unsigned int *)0x40000004u)
#define UART_IER (*(volatile unsigned int *)0x40000004u)
#define UART_LCR (*(volatile unsigned int *)0x4000000Cu)
#define UART_LSR (*(volatile unsigned int *)0x40000014u)

void uart_init(void)
{
    // Select normal register access
    UART_LCR = 0x03;

    // Disable UART interrupts
    UART_IER = 0x00;

    // Enable divisor latch access (DLAB = 1)
    UART_LCR = 0x83;

    // Configure baud rate divider = 326
    UART_DLL = 0x46;
    UART_DLM = 0x01;

    // Disable DLAB and configure 8N1
    UART_LCR = 0x03;
}

void uart_send_char(char ch)
{
    // Wait until Transmit Holding Register is empty
    while ((UART_LSR & (1u << 5)) == 0u)
    {
    }

    // Transmit character
    UART_THR = (unsigned int)(unsigned char)ch;
}

void uart_send_string(const char *str)
{
    while (*str != '\0')
    {
        uart_send_char(*str);
        str++;
    }
}

int main(void)
{
    uart_init();

    uart_send_string("Hello World\r\n");

    // Wait until transmission is complete
    while ((UART_LSR & (1u << 6)) == 0u)
    {
    }

    while (1)
    {
    }
}

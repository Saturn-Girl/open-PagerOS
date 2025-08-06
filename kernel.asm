; Minimal AVR "kernel" (bare-metal code)
; Target: ATmega328P
; MADE BY CHATGPT
; Function: Blink LED on PORTB0

.include "m328pdef.inc"   ; Include device definitions

.org 0x0000
    rjmp RESET            ; Reset vector

RESET:
    ; Set up stack pointer
    ldi r16, low(RAMEND)
    out SPL, r16
    ldi r16, high(RAMEND)
    out SPH, r16

    ; Configure PORTB0 as output
    ldi r16, 0x01         ; Binary 00000001
    out DDRB, r16

MAIN_LOOP:
    sbi PORTB, 0          ; Set PORTB0 HIGH (LED ON)
    rcall DELAY

    cbi PORTB, 0          ; Set PORTB0 LOW (LED OFF)
    rcall DELAY

    rjmp MAIN_LOOP        ; Repeat forever

; Simple delay routine
DELAY:
    ldi r18, 0xFF
DELAY_LOOP:
    dec r18
    brne DELAY_LOOP
    ret

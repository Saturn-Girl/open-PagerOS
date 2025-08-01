; Assume LCD initialized earlier
; PORTD and PORTB used for control/data (example only)
; RS = PD0, E = PD1, Data = PORTB

.include "m328pdef.inc"

ldi r16, 0x85      ; Command: Set cursor to pos 5 on line 2 (0x80 + addr)
rcall lcd_cmd

ldi r16, '_'       ; Display "_"
rcall lcd_data

rcall delay_400ms

ldi r16, 0x85      ; Set cursor again
rcall lcd_cmd

ldi r16, ' '       ; Blank space
rcall lcd_data

rcall delay_400ms

rjmp loop

; ---------------------------------
; lcd_cmd: send command to LCD
; lcd_data: send data (char)
; delay_400ms: wait function (manually coded)
; r16 = data to send

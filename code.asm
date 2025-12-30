SENSOR_L BIT P1.0
SENSOR_R BIT P1.1

MOTOR_L_1 BIT P2.0
MOTOR_L_2 BIT P2.1
MOTOR_R_1 BIT P2.2
MOTOR_R_2 BIT P2.3

ORG 0000H
LJMP MAIN

ORG 0030H
MAIN:
    MOV P1, #0FFH      ; Port 1 as input
    MOV P2, #00H       ; Port 2 as output, motors OFF
LOOP_CHECK:
    JNB SENSOR_L, LEFT_BLACK   ; If Left = 0
    SJMP LEFT_WHITE            ; Else Left = 1
LEFT_BLACK:
    JNB SENSOR_R, GO_FORWARD   ; (0,0) ? dúng line
    SJMP TURN_LEFT             ; (0,1) ? line bên trái
LEFT_WHITE:
    JNB SENSOR_R, TURN_RIGHT   ; (1,0) ? line bên ph?i
    SJMP STOP_ROBOT            ; (1,1) ? m?t line
GO_FORWARD:
    SETB MOTOR_L_1
    CLR  MOTOR_L_2
    SETB MOTOR_R_1
    CLR  MOTOR_R_2
    SJMP LOOP_CHECK

TURN_LEFT:
    CLR  MOTOR_L_1
    CLR  MOTOR_L_2
    SETB MOTOR_R_1
    CLR  MOTOR_R_2
    SJMP LOOP_CHECK

TURN_RIGHT:
    SETB MOTOR_L_1
    CLR  MOTOR_L_2
    CLR  MOTOR_R_1
    CLR  MOTOR_R_2
    SJMP LOOP_CHECK

STOP_ROBOT:
    CLR MOTOR_L_1
    CLR MOTOR_L_2
    CLR MOTOR_R_1
    CLR MOTOR_R_2
    SJMP LOOP_CHECK

END
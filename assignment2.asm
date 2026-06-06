;=========================================================================
; Name & Email must be EXACTLY as in Gradescope roster!
; Name: Isaiah Alcayde
; Email: ialca006@ucr.edu
; 
; Assignment name: Assignment 2
; Lab section: 021
; TA: Javad
; 
; I hereby certify that I have not received assistance on this assignment,
; or used code, from ANY outside source other than the instruction team
; (apart from what was provided in the starter file).
;
;=========================================================================

.ORIG x3000			; Program begins here
;-------------
;Instructions
;-------------

;----------------------------------------------
;output prompt
;----------------------------------------------	
LEA R0, intro			; get starting address of prompt string
PUTS			    	; Invokes BIOS routine to output string

;-------------------------------
;INSERT YOUR CODE here
;--------------------------------
GETC ; prompts the user for input, stores whatever they put into R0
OUT ; we will echo what the user prompted at R0
ADD R1, R0, #0 ; we have stored the user's input into Register 1

LEA R0, newline
PUTS

GETC ; we will ask the user again for their 2nd input 
OUT ; outputting what they put.
ADD R2, R0, #0 ; we will store their 2nd number in Register 2 now 

LEA R0, newline			
PUTS

; now that we have all of the user data, we need to echo back the equation
; to output the equation we need to load each part of the equation into R0 because OUT only outputs at R0

ADD R0, R1, #0 ; R0 now has the user's first ipnutted value
OUT ; output the register 

LEA R0, dash ; the subtraction sign
PUTS

ADD R0, R2, #0 ; the user's 2nd inputted value
OUT

LEA R0, equal ; the equal symbol
PUTS

; convert to binary
ADD R1, R1, #-12
ADD R1, R1, #-12
ADD R1, R1, #-12
ADD R1, R1, #-12

ADD R2, R2, #-12
ADD R2, R2, #-12
ADD R2, R2, #-12
ADD R2, R2, #-12

; now we can do the math
; take the 2's complement of the 2nd inputted number
ADD R3, R2, #0 ; loads R2 value into R3
NOT R3, R3 ; inverts to get 1's complement
ADD R3, R3, #1 ; add 1 to get two's complement

; adding the two values now
ADD R4, R1, R3 ; R4 <- (R1) + (R3)

; if the result is negative or not, we will go to a different branch
BRn negativeNumber
    
; convert the resulting number back to a printable character and output it
; ascii number range is 48 to 57 (0-9)

ADD R4, R4, #12 
ADD R4, R4, #12
ADD R4, R4, #12
ADD R4, R4, #12 ; these adds equal 48 which is the valid range for the ascii numbers

ADD R0, R4 #0 ;load R0 with R4's value (the result)
OUT

LEA R0, newline			
PUTS

HALT

negativeNumber
    ; the result is negative. so we will take the magnitude of the result
    ADD R5, R4, #0 ; we load the value into another register
    NOT R5, R5 ; we invert the bits (one's complement)
    ADD R5, R5, #1 ; we will add 1 (two's complement)
    
    ADD R5, R5, #12 ; add 12 four times to get the valid ascii range
    ADD R5, R5, #12
    ADD R5, R5, #12
    ADD R5, R5, #12 
    
    LEA R0, negativeSign
    PUTS
    
    ADD R0, R5, #0 ;load R0 with R5's value (the result)
    OUT
    
    LEA R0, newline			
    PUTS
    
    
    HALT				; Stop execution of program
;------	
;Data
;------
; String to prompt user. Note: already includes terminating newline!
intro 	.STRINGZ	"ENTER two numbers (i.e '0'....'9')\n" 		; prompt string - use with LEA, followed by PUTS.
newline .STRINGZ "\n"	; newline character - use with LD followed by OUT
dash .STRINGZ " - "
equal .STRINGZ " = "
negativeSign .STRINGZ "-"

;---------------	
;END of PROGRAM
;---------------	
.END
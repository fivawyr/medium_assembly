
.data
antwort: .byte 42 
punkte: .byte 200
.align 2 
fehler: .word -1 
.align 2 
magic: .word 0xCAFEBABE
kontostand: .half -1000


# Adresses: 
#   0x00000000 antwort 
#   0x00000001 magic
#   0x00000005 kontostand 
#   0x00000007 punkte 
#   0x00000008 fehler 

# RISV-V uses little endian, order of storage: C8FC18CA
# cant tell the order of error, since its a word full of FF


# alignment: 
# magic and kontostand have odd adresses (because of antwort), so there are not 
# natural aligned 
.text
    la s0, antwort
    la s1, magic 
    la s2, kontostand
    la s3, punkte 
    la s4, fehler



# ----------------------------------------------------------------
# Ab hier nichts ändern: Programmende
# ----------------------------------------------------------------

    # Platzhalter: Setzen Sie hier einen Breakpoint, um sich
    # Register und Speicher anzusehen, bevor das Programm endet.
    nop

    # Programm mit exit (ID 10) beenden
    li a0, 10
    ecall

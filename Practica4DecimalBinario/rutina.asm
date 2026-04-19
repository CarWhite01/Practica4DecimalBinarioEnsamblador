.586
.model flat, C  ; Fundamental: usar modelo C en lugar de stdcall

.code
; Recibimos los dos parámetros que nos mandó el C++
ConvertirABinario PROC, numero:DWORD, ptrCadena:PTR BYTE

    MOV EAX, numero            ; Cargamos el numero ingresado
    MOV EDI, ptrCadena         ; EDI apunta al arreglo vacío que nos prestó C++
    MOV ECX, 32                ; Analizaremos 32 bits
    MOV EBX, 0                 ; Bandera para ignorar los ceros a la izquierda

analizar_bits:
    SHL EAX, 1                 ; Recorremos los bits
    JC es_uno                  
    
    CMP EBX, 0                 
    JE siguiente               
    MOV BYTE PTR [EDI], '0'    ; Escribimos '0' en el arreglo de C
    INC EDI                    
    JMP siguiente

es_uno:
    MOV EBX, 1                 
    MOV BYTE PTR [EDI], '1'    ; Escribimos '1' en el arreglo de C++
    INC EDI                    

siguiente:
    LOOP analizar_bits         

    ; Por si el usuario mete un cero exacto
    CMP EBX, 0                 
    JNE finalizar_cadena
    MOV BYTE PTR [EDI], '0'    
    INC EDI

finalizar_cadena:
    MOV BYTE PTR [EDI], 0      ; Le ponemos el terminador a la cadena para que C++ no imprima basura

    RET                        ; Regresamos el control a .cpp
ConvertirABinario ENDP
END
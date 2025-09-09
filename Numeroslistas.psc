funcion guardardatos(numeroo)
	definir v Como Entero
	para v<- 1 hasta 5 con paso 1 hacer 
		escribir "ingrese un numero ", v, ":"
		leer numeroo[v]
	FinPara
FinFuncion

Funcion mostrardatos(numeroo)
	definir v Como Entero
	escribir "los numeros son: "
	para v<- 1 hasta 5 con paso 1 hacer
		escribir "posicion ", v, ":", numeroo[v]
	FinPara
FinFuncion

funcion modificardatos(numeroo)
	definir modidato Como Entero
	escribir "ingrese la posicion a modificar (1-5):"
	leer modidato
	si modidato>=1 y modidato<=5
		entonces 
		escribir "dato actual en posicion ", modidato, ":", numeroo[modidato]
		escribir "ingrese el nuevo dato: "
		leer numeroo[modidato]
	SiNo
		escribir "posicion invalida."
	FinSi
FinFuncion

funcion suma<- sumar(numeroo)
	definir v, suma Como Entero
	suma<-0
	para v<- 1 hasta 5 con paso 1 hacer 
		suma<- suma + numeroo[v]
	FinPara
FinFuncion

Algoritmo Numeroslistas
	Definir opcion_dato, v, suma Como Entero
    Dimension numeroo[5]
	
	
    Repetir
        Escribir "===== MENÚ ====="
        Escribir "1. Guardar 5 datos"
        Escribir "2. Mostrar datos"
        Escribir "3. modificar datos"
        Escribir "4. Sumar"
		escribir "5. salir"
        Leer opcion_dato
		
		segun opcion_dato hacer
			caso 1: 
				guardardatos(numeroo)
				
			caso 2:
				mostrardatos(numeroo)
				
			caso 3:
				modificardatos(numeroo)
				
			caso 4: 
				suma<-sumar(numeroo)
				escribir "la suma de los datos es: ", suma
				
			caso 5:
				escribir "saliendo del programa..."
			De Otro Modo:
				escribir "opcion invalida."
			
		FinSegun
		hasta que opcion_dato=5
FinAlgoritmo
    

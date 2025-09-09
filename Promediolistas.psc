Funcion guardarnotas(notas)
	Definir v Como Entero
	Para v<-1 Hasta 3 Con Paso 1 Hacer
		Escribir "Ingrese la nota ", v, ":"
		Leer notas[v]
	FinPara
FinFuncion

Funcion mostrarnotas(notas)
	Definir v Como Entero
	Escribir "Las notas almacenadas son:"
	Para v<-1 Hasta 3 Con Paso 1 Hacer
		Escribir "Nota ", v, ": ", notas[v]
	FinPara
FinFuncion

Funcion modificarnotas(notas)
	Definir posdato Como Entero
	Escribir "Ingrese la posición de la nota a modificar (1-3):"
	Leer posdato
	Si posdato>=1 Y posdato<=3 Entonces
		Escribir "Nota actual en posición ", posdato, ": ", notas[posdato]
		Escribir "Ingrese la nueva nota: "
		Leer notas[posdato]
	SiNo
		Escribir "Posición inválida."
	FinSi
FinFuncion

Funcion promedio<-calcularpromedio(notas)
	Definir v Como Entero
	Definir suma, promedio Como Real
	suma<-0
	Para v<-1 Hasta 3 Con Paso 1 Hacer
		suma<-suma + notas[v]
	FinPara
	promedio<-suma/3
FinFuncion

Algoritmo PromedioNotas
	Definir opcion Como Entero
	Definir promedio Como Real
	Dimension notas[3]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar notas"
		Escribir "2. Mostrar notas"
		Escribir "3. Modificar nota"
		Escribir "4. Calcular promedio"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarnotas(notas)
			Caso 2:
				mostrarnotas(notas)
			Caso 3:
				modificarnotas(notas)
			Caso 4:
				promedio<-calcularpromedio(notas)
				Escribir "El promedio de las notas es: ", promedio
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion=5
FinAlgoritmo


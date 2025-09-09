Funcion guardardatos(edades)
	Definir v, nacimiento, actual Como Entero
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		Escribir "Ingrese el año de nacimiento de la persona ", v, ":"
		Leer nacimiento
		Escribir "Ingrese el año actual:"
		Leer actual
		edades[v] <- actual - nacimiento
	FinPara
FinFuncion

Funcion mostrardatos(edades)
	Definir v Como Entero
	Escribir "Edades calculadas:"
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		Escribir "Persona ", v, ": ", edades[v], " años"
	FinPara
FinFuncion

Funcion modificardatos(edades)
	Definir persona, nacimiento, actual Como Entero
	Escribir "Ingrese el número de persona a modificar (1-3):"
	Leer persona
	Si persona>=1 Y persona<=3 Entonces
		Escribir "Edad actual de la persona ", persona, ": ", edades[persona]
		Escribir "Ingrese el nuevo año de nacimiento:"
		Leer nacimiento
		Escribir "Ingrese el año actual:"
		Leer actual
		edades[persona] <- actual - nacimiento
	SiNo
		Escribir "Número inválido."
	FinSi
FinFuncion

Algoritmo CalcularEdades
	Definir opcion Como Entero
	Dimension edades[3]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar edades (con fecha de nacimiento y actual)"
		Escribir "2. Mostrar edades"
		Escribir "3. Modificar datos de una persona"
		Escribir "4. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardardatos(edades)
			Caso 2:
				mostrardatos(edades)
			Caso 3:
				modificardatos(edades)
			Caso 4:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 4
FinAlgoritmo


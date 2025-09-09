Funcion guardardatos(medidas)
	Escribir "Ingrese la base del rectángulo:"
	Leer medidas[1]
	Escribir "Ingrese la altura del rectángulo:"
	Leer medidas[2]
FinFuncion

Funcion mostrardatos(medidas)
	Escribir "Base del rectángulo: ", medidas[1]
	Escribir "Altura del rectángulo: ", medidas[2]
FinFuncion

Funcion modificardatos(medidas)
	Definir posdato Como Entero
	Escribir "¿Qué desea modificar?"
	Escribir "1. Base"
	Escribir "2. Altura"
	Leer posdato
	
	Si posdato = 1 Entonces
		Escribir "Valor actual de la base: ", medidas[1]
		Escribir "Ingrese el nuevo valor de la base:"
		Leer medidas[1]
	SiNo
		Si posdato = 2 Entonces
			Escribir "Valor actual de la altura: ", medidas[2]
			Escribir "Ingrese el nuevo valor de la altura:"
			Leer medidas[2]
		SiNo
			Escribir "Opción inválida."
		FinSi
	FinSi
FinFuncion

Funcion area <- calcularArea(medidas)
	Definir area Como Real
	area <- medidas[1] * medidas[2]
FinFuncion

Algoritmo AreaRectangulo
	Definir opcion Como Entero
	Definir resultado Como Real
	Dimension medidas[2]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar base y altura"
		Escribir "2. Mostrar datos"
		Escribir "3. Modificar datos"
		Escribir "4. Calcular área"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardardatos(medidas)
			Caso 2:
				mostrardatos(medidas)
			Caso 3:
				modificardatos(medidas)
			Caso 4:
				resultado <- calcularArea(medidas)
				Escribir "El área del rectángulo es: ", resultado
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


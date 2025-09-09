Funcion guardardatos(temperatura)
	Escribir "Ingrese la temperatura en Celsius:"
	Leer temperatura[1]
FinFuncion

Funcion mostrardatos(temperatura)
	Escribir "Temperatura en Celsius: ", temperatura[1]
	Escribir "Temperatura en Fahrenheit: ", temperatura[2]
FinFuncion

Funcion modificardatos(temperatura)
	Escribir "Valor actual en Celsius: ", temperatura[1]
	Escribir "Ingrese la nueva temperatura en Celsius:"
	Leer temperatura[1]
FinFuncion

Funcion convertir(temperatura)
	temperatura[2] <- (temperatura[1] * 9/5) + 32
FinFuncion

Algoritmo ConversionTemperatura
	Definir opcion Como Entero
	Dimension temperatura[2]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar temperatura en Celsius"
		Escribir "2. Mostrar temperaturas"
		Escribir "3. Modificar temperatura en Celsius"
		Escribir "4. Convertir a Fahrenheit"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardardatos(temperatura)
			Caso 2:
				mostrardatos(temperatura)
			Caso 3:
				modificardatos(temperatura)
			Caso 4:
				convertir(temperatura)
				Escribir "Conversión realizada."
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


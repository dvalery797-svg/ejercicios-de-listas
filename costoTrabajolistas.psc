Funcion guardardatos(datos)
	Escribir "Ingrese el tiempo trabajado (en horas):"
	Leer datos[1]
	Escribir "Ingrese la tarifa por hora:"
	Leer datos[2]
FinFuncion

Funcion mostrardatos(datos)
	Escribir "Tiempo trabajado: ", datos[1], " horas"
	Escribir "Tarifa por hora: ", datos[2]
FinFuncion

Funcion modificardatos(datos)
	Definir opcion Como Entero
	Escribir "¿Qué desea modificar?"
	Escribir "1. Tiempo trabajado"
	Escribir "2. Tarifa por hora"
	Leer opcion
	
	Si opcion = 1 Entonces
		Escribir "Tiempo actual: ", datos[1]
		Escribir "Ingrese el nuevo tiempo:"
		Leer datos[1]
	SiNo
		Si opcion = 2 Entonces
			Escribir "Tarifa actual: ", datos[2]
			Escribir "Ingrese la nueva tarifa:"
			Leer datos[2]
		SiNo
			Escribir "Opción inválida."
		FinSi
	FinSi
FinFuncion

Funcion costo <- calcularCosto(datos)
	costo <- datos[1] * datos[2]
FinFuncion

Algoritmo CostoTrabajo
	Definir opcion Como Entero
	Definir total Como Real
	Dimension datos[2]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar tiempo y tarifa"
		Escribir "2. Mostrar datos"
		Escribir "3. Modificar datos"
		Escribir "4. Calcular costo total"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardardatos(datos)
			Caso 2:
				mostrardatos(datos)
			Caso 3:
				modificardatos(datos)
			Caso 4:
				total <- calcularCosto(datos)
				Escribir "El costo total es: ", total
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


Funcion guardardatos(datos)
	Escribir "Ingrese el total de ingresos:"
	Leer datos[1]
	Escribir "Ingrese el total de gastos:"
	Leer datos[2]
FinFuncion

Funcion mostrardatos(datos)
	Escribir "Ingresos: ", datos[1]
	Escribir "Gastos: ", datos[2]
FinFuncion

Funcion modificardatos(datos)
	Definir opcion Como Entero
	Escribir "¿Qué desea modificar?"
	Escribir "1. Ingresos"
	Escribir "2. Gastos"
	Leer opcion
	
	Si opcion = 1 Entonces
		Escribir "Ingresos actuales: ", datos[1]
		Escribir "Ingrese el nuevo valor de ingresos:"
		Leer datos[1]
	SiNo
		Si opcion = 2 Entonces
			Escribir "Gastos actuales: ", datos[2]
			Escribir "Ingrese el nuevo valor de gastos:"
			Leer datos[2]
		SiNo
			Escribir "Opción inválida."
		FinSi
	FinSi
FinFuncion

Funcion ganancia <- calcularGanancia(datos)
	ganancia <- datos[1] - datos[2]
FinFuncion

Algoritmo GananciaNeta
	Definir opcion Como Entero
	Definir resultado Como Real
	Dimension datos[2]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar ingresos y gastos"
		Escribir "2. Mostrar datos"
		Escribir "3. Modificar datos"
		Escribir "4. Calcular ganancia neta"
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
				resultado <- calcularGanancia(datos)
				Escribir "La ganancia neta es: ", resultado
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


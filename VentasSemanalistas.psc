Funcion guardarVentas(ventas)
	Definir v Como Entero
	Para v <- 1 Hasta 7 Con Paso 1 Hacer
		Escribir "Ingrese las ventas del día ", v, ":"
		Leer ventas[v]
	FinPara
FinFuncion

Funcion mostrarVentas(ventas)
	Definir v Como Entero
	Escribir "Ventas registradas en la semana:"
	Para v <- 1 Hasta 7 Con Paso 1 Hacer
		Escribir "Día ", v, ": ", ventas[v]
	FinPara
FinFuncion

Funcion modificarVenta(ventas)
	Definir dia Como Entero
	Escribir "Ingrese el día que desea modificar (1-7):"
	Leer dia
	Si dia>=1 Y dia<=7 Entonces
		Escribir "Venta actual del día ", dia, ": ", ventas[dia]
		Escribir "Ingrese la nueva venta:"
		Leer ventas[dia]
	SiNo
		Escribir "Día inválido."
	FinSi
FinFuncion

Funcion total <- sumarVentas(ventas)
	Definir v Como Entero
	Definir suma Como Real
	suma <- 0
	Para v <- 1 Hasta 7 Con Paso 1 Hacer
		suma <- suma + ventas[v]
	FinPara
	total <- suma
FinFuncion

Algoritmo VentasSemana
	Definir opcion Como Entero
	Definir total Como Real
	Dimension ventas[7]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar ventas de la semana"
		Escribir "2. Mostrar ventas"
		Escribir "3. Modificar venta de un día"
		Escribir "4. Calcular total de ventas"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarVentas(ventas)
			Caso 2:
				mostrarVentas(ventas)
			Caso 3:
				modificarVenta(ventas)
			Caso 4:
				total <- sumarVentas(ventas)
				Escribir "El total de ventas de la semana es: ", total
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


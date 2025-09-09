Funcion guardarVentas(ventas)
	Definir v Como Entero
	Definir cantidad, precio Como Real
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		Escribir "Ingrese la cantidad vendida del producto ", v, ":"
		Leer cantidad
		Escribir "Ingrese el precio unitario del producto ", v, ":"
		Leer precio
		ventas[v] <- cantidad * precio
	FinPara
FinFuncion

Funcion mostrarVentas(ventas)
	Definir v Como Entero
	Escribir "Subtotales de productos:"
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		Escribir "Producto ", v, ": $", ventas[v]
	FinPara
FinFuncion

Funcion modificarVenta(ventas)
	Definir posdato Como Entero
	Definir cantidad, precio Como Real
	Escribir "Ingrese el número de producto a modificar (1-3):"
	Leer posdato
	Si posdato>=1 Y posdato<=3 Entonces
		Escribir "Subtotal actual del producto ", posdato, ": $", ventas[posdato]
		Escribir "Ingrese la nueva cantidad:"
		Leer cantidad
		Escribir "Ingrese el nuevo precio unitario:"
		Leer precio
		ventas[posdato] <- cantidad * precio
	SiNo
		Escribir "Número inválido."
	FinSi
FinFuncion

Funcion total <- calcularTotal(ventas)
	Definir v Como Entero
	Definir suma Como Real
	suma <- 0
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		suma <- suma + ventas[v]
	FinPara
	total <- suma
FinFuncion

Algoritmo VentasProductos
	Definir opcion Como Entero
	Definir total Como Real
	Dimension ventas[3]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar ventas (cantidad y precio)"
		Escribir "2. Mostrar subtotales"
		Escribir "3. Modificar un producto"
		Escribir "4. Calcular total a pagar"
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
				total <- calcularTotal(ventas)
				Escribir "El total a pagar por los 3 productos es: $", total
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


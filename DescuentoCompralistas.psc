Funcion guardardatos(precios, cantidades)
	Definir v Como Entero
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		Escribir "Ingrese el precio unitario del producto ", v, ":"
		Leer precios[v]
		Escribir "Ingrese la cantidad del producto ", v, ":"
		Leer cantidades[v]
	FinPara
FinFuncion

Funcion mostrardatos(precios, cantidades)
	Definir v Como Entero
	Escribir "Productos registrados:"
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		Escribir "Producto ", v, " -> Precio: ", precios[v], "  Cantidad: ", cantidades[v]
	FinPara
FinFuncion

Funcion modificardatos(precios, cantidades)
	Definir posdato Como Entero
	Escribir "Ingrese la posición del producto a modificar (1-3):"
	Leer posdato
	Si posdato>=1 Y posdato<=3 Entonces
		Escribir "Producto ", posdato, " actual -> Precio: ", precios[posdato], "  Cantidad: ", cantidades[posdato]
		Escribir "Ingrese el nuevo precio unitario:"
		Leer precios[posdato]
		Escribir "Ingrese la nueva cantidad:"
		Leer cantidades[posdato]
	SiNo
		Escribir "Posición inválida."
	FinSi
FinFuncion

Funcion total <- calcularTotal(precios, cantidades)
	Definir v Como Entero
	Definir suma Como Real
	suma <- 0
	Para v <- 1 Hasta 3 Con Paso 1 Hacer
		suma <- suma + (precios[v] * cantidades[v])
	FinPara
	total <- suma
FinFuncion

Funcion final <- calcularDescuento(precios, cantidades, descuento)
	Definir total Como Real
	total <- calcularTotal(precios, cantidades)
	final <- total - (total * descuento / 100)
FinFuncion

Algoritmo DescuentoCompra
	Definir opcion Como Entero
	Definir Total, PrecioFinal Como Real
	Definir descuento Como Real
	Dimension precios[3], cantidades[3]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar datos de productos"
		Escribir "2. Mostrar datos"
		Escribir "3. Modificar datos"
		Escribir "4. Calcular total sin descuento"
		Escribir "5. Calcular precio final con descuento"
		Escribir "6. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardardatos(precios, cantidades)
			Caso 2:
				mostrardatos(precios, cantidades)
			Caso 3:
				modificardatos(precios, cantidades)
			Caso 4:
				Total <- calcularTotal(precios, cantidades)
				Escribir "El total de la compra es: ", Total
			Caso 5:
				Escribir "Ingrese el porcentaje de descuento a aplicar:"
				Leer descuento
				PrecioFinal <- calcularDescuento(precios, cantidades, descuento)
				Escribir "El precio final con ", descuento, "% de descuento es: ", PrecioFinal
			Caso 6:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 6
FinAlgoritmo

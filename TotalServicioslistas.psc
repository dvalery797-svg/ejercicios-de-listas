Funcion guardarServicios(servicios)
	Definir v Como Entero
	Para v <- 1 Hasta 4 Con Paso 1 Hacer
		Escribir "Ingrese el valor del servicio ", v, ":"
		Leer servicios[v]
	FinPara
FinFuncion

Funcion mostrarServicios(servicios)
	Definir v Como Entero
	Escribir "Valores de los servicios:"
	Para v <- 1 Hasta 4 Con Paso 1 Hacer
		Escribir "Servicio ", v, ": $", servicios[v]
	FinPara
FinFuncion

Funcion modificarServicio(servicios)
	Definir serv Como Entero
	Escribir "Ingrese el número del servicio a modificar (1-4):"
	Leer serv
	Si serv>=1 Y serv<=4 Entonces
		Escribir "Valor actual del servicio ", serv, ": $", servicios[serv]
		Escribir "Ingrese el nuevo valor:"
		Leer servicios[serv]
	SiNo
		Escribir "Número inválido."
	FinSi
FinFuncion

Funcion total <- calcularTotal(servicios)
	Definir v Como Entero
	Definir suma Como Real
	suma <- 0
	Para v <- 1 Hasta 4 Con Paso 1 Hacer
		suma <- suma + servicios[v]
	FinPara
	total <- suma
FinFuncion

Algoritmo TotalServicios
	Definir opcion Como Entero
	Definir total Como Real
	Dimension servicios[4]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar valores de servicios"
		Escribir "2. Mostrar valores"
		Escribir "3. Modificar un servicio"
		Escribir "4. Calcular total a pagar"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarServicios(servicios)
			Caso 2:
				mostrarServicios(servicios)
			Caso 3:
				modificarServicio(servicios)
			Caso 4:
				total <- calcularTotal(servicios)
				Escribir "El total a pagar por los servicios es: $", total
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


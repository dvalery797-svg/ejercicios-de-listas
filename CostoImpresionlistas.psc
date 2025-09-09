Funcion guardarPaginas(paginas)
	Definir v Como Entero
	Para v <- 1 Hasta 5 Con Paso 1 Hacer
		Escribir "Ingrese la cantidad de páginas del trabajo ", v, ":"
		Leer paginas[v]
	FinPara
FinFuncion

Funcion mostrarPaginas(paginas)
	Definir v Como Entero
	Escribir "Trabajos de impresión (páginas):"
	Para v <- 1 Hasta 5 Con Paso 1 Hacer
		Escribir "Trabajo ", v, ": ", paginas[v], " páginas"
	FinPara
FinFuncion

Funcion modificarPaginas(paginas)
	Definir posdato Como Entero
	Escribir "Ingrese el número del trabajo a modificar (1-5):"
	Leer posdato
	Si posdato>=1 Y posdato<=5 Entonces
		Escribir "Páginas actuales del trabajo ", posdato, ": ", paginas[posdato]
		Escribir "Ingrese la nueva cantidad de páginas:"
		Leer paginas[posdato]
	SiNo
		Escribir "Número de trabajo inválido."
	FinSi
FinFuncion

Funcion total <- calcularCosto(paginas, precio)
	Definir v Como Entero
	Definir suma Como Real
	suma <- 0
	Para v <- 1 Hasta 5 Con Paso 1 Hacer
		suma <- suma + (paginas[v] * precio)
	FinPara
	total <- suma
FinFuncion

Algoritmo CostoImpresion
	Definir opcion Como Entero
	Definir precio, total Como Real
	Dimension paginas[5]
	
	Escribir "Ingrese el precio por página:"
	Leer precio
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar cantidad de páginas"
		Escribir "2. Mostrar trabajos"
		Escribir "3. Modificar páginas de un trabajo"
		Escribir "4. Calcular costo total de impresión"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarPaginas(paginas)
			Caso 2:
				mostrarPaginas(paginas)
			Caso 3:
				modificarPaginas(paginas)
			Caso 4:
				total <- calcularCosto(paginas, precio)
				Escribir "El costo total de impresión es: $", total
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


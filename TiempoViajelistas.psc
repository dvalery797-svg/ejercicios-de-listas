Funcion guardarTiempos(tiempos)
	Definir v Como Entero
	Para v <- 1 Hasta 5 Con Paso 1 Hacer
		Escribir "Ingrese el tiempo del tramo ", v, " (en horas):"
		Leer tiempos[v]
	FinPara
FinFuncion

Funcion mostrarTiempos(tiempos)
	Definir v Como Entero
	Escribir "Tiempos parciales del viaje:"
	Para v <- 1 Hasta 5 Con Paso 1 Hacer
		Escribir "Tramo ", v, ": ", tiempos[v], " horas"
	FinPara
FinFuncion

Funcion modificarTiempo(tiempos)
	Definir tramo Como Entero
	Escribir "Ingrese el tramo a modificar (1-5):"
	Leer tramo
	Si tramo>=1 Y tramo<=5 Entonces
		Escribir "Tiempo actual del tramo ", tramo, ": ", tiempos[tramo], " horas"
		Escribir "Ingrese el nuevo tiempo:"
		Leer tiempos[tramo]
	SiNo
		Escribir "Número de tramo inválido."
	FinSi
FinFuncion

Funcion total <- calcularTiempoTotal(tiempos)
	Definir v Como Entero
	Definir suma Como Real
	suma <- 0
	Para v <- 1 Hasta 5 Con Paso 1 Hacer
		suma <- suma + tiempos[v]
	FinPara
	total <- suma
FinFuncion

Algoritmo TiempoViaje
	Definir opcion Como Entero
	Definir total Como Real
	Dimension tiempos[5]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar tiempos de los tramos"
		Escribir "2. Mostrar tiempos parciales"
		Escribir "3. Modificar un tramo"
		Escribir "4. Calcular tiempo total del viaje"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarTiempos(tiempos)
			Caso 2:
				mostrarTiempos(tiempos)
			Caso 3:
				modificarTiempo(tiempos)
			Caso 4:
				total <- calcularTiempoTotal(tiempos)
				Escribir "El tiempo total del viaje es: ", total, " horas"
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo

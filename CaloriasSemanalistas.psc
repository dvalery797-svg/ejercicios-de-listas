Funcion guardarCalorias(calorias)
	Definir v Como Entero
	Para v <- 1 Hasta 7 Con Paso 1 Hacer
		Escribir "Ingrese las calorías consumidas en el día ", v, ":"
		Leer calorias[v]
	FinPara
FinFuncion

Funcion mostrarCalorias(calorias)
	Definir v Como Entero
	Escribir "Calorías consumidas en la semana:"
	Para v <- 1 Hasta 7 Con Paso 1 Hacer
		Escribir "Día ", v, ": ", calorias[v], " calorías"
	FinPara
FinFuncion

Funcion modificarCalorias(calorias)
	Definir dia Como Entero
	Escribir "Ingrese el día a modificar (1-7):"
	Leer dia
	Si dia>=1 Y dia<=7 Entonces
		Escribir "Calorías actuales del día ", dia, ": ", calorias[dia]
		Escribir "Ingrese el nuevo valor:"
		Leer calorias[dia]
	SiNo
		Escribir "Día inválido."
	FinSi
FinFuncion

Funcion total <- sumarCalorias(calorias)
	Definir v Como Entero
	Definir suma Como Entero
	suma <- 0
	Para v <- 1 Hasta 7 Con Paso 1 Hacer
		suma <- suma + calorias[v]
	FinPara
	total <- suma
FinFuncion

Algoritmo CaloriasSemana
	Definir opcion Como Entero
	Definir total Como Entero
	Dimension calorias[7]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar calorías de la semana"
		Escribir "2. Mostrar calorías por día"
		Escribir "3. Modificar calorías de un día"
		Escribir "4. Calcular total semanal de calorías"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarCalorias(calorias)
			Caso 2:
				mostrarCalorias(calorias)
			Caso 3:
				modificarCalorias(calorias)
			Caso 4:
				total <- sumarCalorias(calorias)
				Escribir "El total de calorías consumidas en la semana es: ", total
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


Funcion guardardatos(imc)
	Definir v Como Entero
	Definir peso, altura Como Real
	Para v <- 1 Hasta 2 Con Paso 1 Hacer
		Escribir "Ingrese el peso (kg) de la persona ", v, ":"
		Leer peso
		Escribir "Ingrese la altura (m) de la persona ", v, ":"
		Leer altura
		imc[v] <- peso / (altura * altura)
	FinPara
FinFuncion

Funcion mostrardatos(imc)
	Definir v Como Entero
	Escribir "Índice de Masa Corporal (IMC):"
	Para v <- 1 Hasta 2 Con Paso 1 Hacer
		Escribir "Persona ", v, ": ", imc[v]
	FinPara
FinFuncion

Funcion modificardatos(imc)
	Definir persona Como Entero
	Definir peso, altura Como Real
	Escribir "Ingrese el número de persona a modificar (1-2):"
	Leer persona
	Si persona>=1 Y persona<=2 Entonces
		Escribir "IMC actual de la persona ", persona, ": ", imc[persona]
		Escribir "Ingrese el nuevo peso (kg):"
		Leer peso
		Escribir "Ingrese la nueva altura (m):"
		Leer altura
		imc[persona] <- peso / (altura * altura)
	SiNo
		Escribir "Número inválido."
	FinSi
FinFuncion

Algoritmo IMCdosPersonas
	Definir opcion Como Entero
	Dimension imc[2]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar datos (peso y altura)"
		Escribir "2. Mostrar IMC de las personas"
		Escribir "3. Modificar datos de una persona"
		Escribir "4. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardardatos(imc)
			Caso 2:
				mostrardatos(imc)
			Caso 3:
				modificardatos(imc)
			Caso 4:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 4
FinAlgoritmo


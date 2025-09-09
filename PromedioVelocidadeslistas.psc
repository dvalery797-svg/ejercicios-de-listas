Funcion guardarVelocidades(velocidades)
	Definir v Como Entero
	Definir distancia, tiempo Como Real
	
	Para v <- 1 Hasta 2 Con Paso 1 Hacer
		Escribir "Ingrese la distancia recorrida por el carro ", v, " (en km):"
		Leer distancia
		Escribir "Ingrese el tiempo empleado por el carro ", v, " (en horas):"
		Leer tiempo
		velocidades[v] <- distancia / tiempo
	FinPara
FinFuncion

Funcion mostrarVelocidades(velocidades)
	Definir v Como Entero
	Escribir "Velocidades calculadas:"
	Para v <- 1 Hasta 2 Con Paso 1 Hacer
		Escribir "Carro ", v, ": ", velocidades[v], " km/h"
	FinPara
FinFuncion

Funcion modificarVelocidades(velocidades)
	Definir carro Como Entero
	Definir distancia, tiempo Como Real
	Escribir "Ingrese el número del carro a modificar (1-2):"
	Leer carro
	Si carro>=1 Y carro<=2 Entonces
		Escribir "Velocidad actual del carro ", carro, ": ", velocidades[carro], " km/h"
		Escribir "Ingrese la nueva distancia (km):"
		Leer distancia
		Escribir "Ingrese el nuevo tiempo (h):"
		Leer tiempo
		velocidades[carro] <- distancia / tiempo
	SiNo
		Escribir "Número inválido."
	FinSi
FinFuncion

Funcion promedio <- calcularPromedio(velocidades)
	promedio <- (velocidades[1] + velocidades[2]) / 2
FinFuncion

Algoritmo PromedioVelocidades
	Definir opcion Como Entero
	Definir promedio Como Real
	Dimension velocidades[2]
	
	Repetir
		Escribir "===== MENÚ ====="
		Escribir "1. Guardar distancias y tiempos"
		Escribir "2. Mostrar velocidades"
		Escribir "3. Modificar datos de un carro"
		Escribir "4. Calcular promedio de velocidades"
		Escribir "5. Salir"
		Leer opcion
		
		Segun opcion Hacer
			Caso 1:
				guardarVelocidades(velocidades)
			Caso 2:
				mostrarVelocidades(velocidades)
			Caso 3:
				modificarVelocidades(velocidades)
			Caso 4:
				promedio <- calcularPromedio(velocidades)
				Escribir "El promedio de velocidad de los 2 carros es: ", promedio, " km/h"
			Caso 5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida."
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo


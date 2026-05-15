Funcion valido <- ValidarNombre(texto)
	Definir valido Como Logico
	Definir i Como Entero
	Definir caracter Como Cadena
	valido <- Verdadero
	Si texto = "" Entonces
		valido <- Falso
	SiNo
		Para i <- 1 Hasta Longitud(texto) Con Paso 1 Hacer
			caracter <- Subcadena(texto,i,i)
			
			Si caracter >= "0" Y caracter <= "9" Entonces
				valido <- Falso
			FinSi
		FinPara
	FinSi
FinFuncion
Funcion valido <- ValidarCalificacion(texto, rangoMax)
	Definir valido Como Logico
	Definir i Como Entero
	Definir caracter Como Cadena
	Definir numero Como Entero
	valido <- Verdadero
	Si texto = "" Entonces
		valido <- Falso
	SiNo
		Para i <- 1 Hasta Longitud(texto) Con Paso 1 Hacer
			caracter <- Subcadena(texto,i,i)
			Si caracter < "0" O caracter > "9" Entonces
				valido <- Falso
			FinSi
		FinPara
		Si valido = Verdadero Entonces
			numero <- ConvertirANumero(texto)
			Si numero < 1 O numero > rangoMax Entonces
				valido <- Falso
			FinSi
		FinSi
	FinSi
FinFuncion
Funcion prom <- PromedioAlumno(calificaciones, fila)
	Definir prom Como Real
	prom <- (calificaciones[fila,1] + calificaciones[fila,2]) / 2
FinFuncion
Funcion prom <- PromedioGeneral(calificaciones, n)
	Definir i Como Entero
	Definir suma Como Real
	Definir prom Como Real
	suma <- 0
	Para i <- 1 Hasta n Con Paso 1 Hacer
		suma <- suma + calificaciones[i,1]
		suma <- suma + calificaciones[i,2]
	FinPara
	prom <- suma / (n * 2)
FinFuncion
Funcion prom <- PromedioAsignatura(calificaciones, n, columna)
	Definir i Como Entero
	Definir suma Como Real
	Definir prom Como Real
	suma <- 0
	Para i <- 1 Hasta n Con Paso 1 Hacer
		suma <- suma + calificaciones[i,columna]
	FinPara
	prom <- suma / n
FinFuncion
Algoritmo SistemaDeCalificacionesMatricial
	Definir n, i, j Como Entero
	Definir opcion Como Entero
	Definir rangoMax Como Entero
	Definir nombres Como Cadena
	Definir calificaciones Como Real
	Definir textoCalificacion Como Cadena
	Escribir "Sistema de Calificaciones Matricial"
	Repetir
		Escribir "Ingrese el numero de alumnos"
		Leer n
	Hasta Que n > 0
	Repetir
		Escribir "Elige el rango de calificaciones"
		Escribir "1. De 1 al 10"
		Escribir "2. De 1 al 100"
		Leer opcion
	Hasta Que opcion = 1 O opcion = 2
	Si opcion = 1 Entonces
		rangoMax <- 10
	SiNo
		rangoMax <- 100
	FinSi
	Dimension nombres[n]
	Dimension calificaciones[n,2]
	Para i <- 1 Hasta n Con Paso 1 Hacer
		Repetir
			Escribir "Ingrese nombre del alumno ", i
			Leer nombres[i]
			Si ValidarNombre(nombres[i]) = Falso Entonces
				Escribir "Error, el nombre no es correcto"
			FinSi
		Hasta Que ValidarNombre(nombres[i]) = Verdadero
		Para j <- 1 Hasta 2 Con Paso 1 Hacer
			Repetir
				Escribir "Ingrese calificacion de asignatura ", j
				Leer textoCalificacion
				Si ValidarCalificacion(textoCalificacion, rangoMax) = Falso Entonces
					Escribir "Error, el valor no es correcto"
				FinSi
			Hasta Que ValidarCalificacion(textoCalificacion, rangoMax) = Verdadero
			calificaciones[i,j] <- ConvertirANumero(textoCalificacion)
		FinPara
	FinPara
	Escribir ""
	Escribir "Nombre      Asig1      Asig2      Promedio"
	Para i <- 1 Hasta n Con Paso 1 Hacer
		Escribir nombres[i], "      ", calificaciones[i,1], "      ", calificaciones[i,2], "      ", PromedioAlumno(calificaciones, i)
	FinPara
	Escribir ""
	Escribir "Promedio general del grupo: ", PromedioGeneral(calificaciones, n)
	Escribir "Promedio asignatura 1: ", PromedioAsignatura(calificaciones, n, 1)
	Escribir "Promedio asignatura 2: ", PromedioAsignatura(calificaciones, n, 2)
FinAlgoritmo
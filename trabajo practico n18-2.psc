Algoritmo Ejercicio2_OperacionesArreglo
    Definir arreglo Como Entero;
    Dimension arreglo[10];
    Definir i Como Entero;
    Definir suma, resta, multiplicacion Como Real;
    suma <- 0;
    resta <- 0;
    multiplicacion <- 1;
	
    Escribir "--- Ingreso de 10 números ---";
    Para i <- 0 Hasta 9 Con Paso 1 Hacer
        Escribir "Ingrese el número ", i+1, ":";
        Leer arreglo[10];
    FinPara
    Para i <- 0 Hasta 9 Con Paso 1 Hacer
        suma <- suma + arreglo[10];
        
        Si i = 0 Entonces
            resta <- arreglo[10];
        Sino
            resta <- resta - arreglo[10];
        FinSi
        multiplicacion <- multiplicacion * arreglo[10];
    FinPara
    
    Escribir "--------------------------------";
    Escribir "La suma de todos los números es: ", suma;
    Escribir "La resta (N0 - N1 - N2 - ...) es: ", resta;
    Escribir "La multiplicación de todos los números es: ", multiplicacion;
FinAlgoritmo
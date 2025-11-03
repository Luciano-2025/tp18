Algoritmo Ejercicio1_Vector5Valores
    Definir vector Como Entero;
    Dimension vector[5];
    Definir i Como Entero;
    Escribir "--- Ingreso de valores para el vector ---";
    Para i <- 0 Hasta 4 Con Paso 1 Hacer
        Escribir "Ingrese el valor para la posición ", i, ":";
        Leer vector[ 5 ];
    FinPara
    Escribir "--- Valores ingresados en el vector ---";
    Para i <- 0 Hasta 4 Con Paso 1 Hacer
        Escribir "Posición ", i, ": ", vector[i];
    FinPara
FinAlgoritmo
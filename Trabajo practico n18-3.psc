Algoritmo Ejercicio3
    Definir N, i, valor_a_buscar Como Entero;
    Definir vector Como Entero;
    Definir encontrado Como Logico;
    
    encontrado <- Falso;
    Escribir "Ingrese el tamaño (N) del vector:";
    Leer N;
    Dimension vector[N];
    Escribir "--- Rellenar el vector de tamaño ", N, " ---";
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        Escribir "Ingrese el valor para la posición ", i, ":";
        Leer vector[N];
    FinPara
    
    Escribir "Ingrese el número que desea buscar en el vector:";
    Leer valor_a_buscar;
    
    Escribir "--- Resultados de la búsqueda ---";
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        Si vector[N] = valor_a_buscar Entonces
            Escribir "Valor encontrado en la posición: ", i;
            encontrado <- Verdadero; 
        FinSi
    FinPara
    Si No encontrado Entonces
        Escribir "El número ", valor_a_buscar, " no fue encontrado en el vector.";
    FinSi
FinAlgoritmo

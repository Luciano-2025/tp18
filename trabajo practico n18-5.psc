Algoritmo Ejercicio5_ValorMasGrande
    Definir N, i, valor_maximo Como Entero;
    Definir vector Como Entero;

    Escribir "Ingrese el tamaño (N) del vector:";
    Leer N;
    Dimension vector[N];
    Escribir "--- Rellenar el vector de tamaño ", N, " ---";
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        Escribir "Ingrese el valor para la posición ", i, ":";
        Leer vector[N];
    FinPara
    valor_maximo <- EncontrarValorMasGrande(vector, N);
    Escribir "--------------------------------";
    Escribir "El valor más grande encontrado en el vector es: ", valor_maximo;
FinAlgoritmo
Funcion maximo <- EncontrarValorMasGrande(arr , tam)
    Definir maximo, j Como Entero;

    Si tam > 0 Entonces
        maximo <- arr[j]; 
        
        Para j <- 1 Hasta tam-1 Con Paso 1 Hacer
            Si arr[j] > maximo Entonces
                maximo <- arr[j]; 
            FinSi
        FinPara
    Sino
       
        maximo <- 0; 
    FinSi
FinFuncion
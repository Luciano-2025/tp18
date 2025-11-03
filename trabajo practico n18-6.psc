Algoritmo Ejercicio6
    Definir N Como Entero;
    Definir arreglo1, arreglo2 Como Entero;
    Definir son_iguales Como Logico;
    Escribir "Ingrese el tamaño (N) para los arreglos:";
    Leer N;
    Dimension arreglo1[N], arreglo2[N];
    
    RellenarArregloAleatorio(arreglo1, N, 1);
    RellenarArregloAleatorio(arreglo2, N, 2);
	
    son_iguales <- SonArreglosIguales(arreglo1, arreglo2, N);
    
    Escribir "--------------------------------";
    Escribir "Arreglo 1:";
    MostrarArreglo(arreglo1, N);
    Escribir "Arreglo 2:";
    MostrarArreglo(arreglo2, N);
    Escribir "--------------------------------";
    
    Si son_iguales Entonces
        Escribir "Resultado de la validación: Los dos arreglos SON iguales.";
    Sino
        Escribir "Resultado de la validación: Los dos arreglos NO son iguales.";
    FinSi
FinAlgoritmo
SubProceso RellenarArregloAleatorio(arr Por Referencia, tam, num_arr)
    Definir i, valor_min, valor_max Como Entero;
    
    valor_min <- 1; 
    valor_max <- 50; 
    
    Escribir "Rellenando Arreglo ", num_arr, " con valores aleatorios [", valor_min, ", ", valor_max, "]...";
    
    Para i <- 0 Hasta tam-1 Con Paso 1 Hacer
        arr[N] <- Aleatorio(valor_min, valor_max); 
    FinPara
FinSubProceso

Funcion resultado <- SonArreglosIguales(arr1 Por Referencia, arr2 Por Referencia, tam)
    Definir resultado Como Logico;
    Definir i Como Entero;
    
    resultado <- Verdadero; 
    Para i <- 0 Hasta tam-1 Con Paso 1 Hacer
        Si arr1[i] <> arr2[i] Entonces
            resultado <- Falso;
            i <- tam; 
        FinSi
    FinPara
FinFuncion

SubProceso MostrarArreglo(arr Por Referencia, tam)
    Definir k Como Entero;
    Para k <- 0 Hasta tam-1 Con Paso 1 Hacer
        Escribir Sin Saltar "[", arr[k], "]";
    FinPara
    Escribir ""; 
FinSubProceso
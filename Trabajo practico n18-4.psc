Algoritmo Ejercicio4
    Definir N, i, opcio, valor_max Como Entero;
    Definir vectorA, vectorB, vectorC Como Entero;
    Definir vectorA_lleno, vectorB_lleno Como Logico; 
	
    opcio <- 0;
    valor_max <- 100; 
    vectorA_lleno <- Falso;
    vectorB_lleno <- Falso;
    Escribir "Ingrese el tamaño (N) para todos los vectores:";
    Leer N;
    Dimension vectorA[N];
    Dimension vectorB[N];
    Dimension vectorC[N];
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        vectorC[N] <- 0;
    FinPara

    Mientras opcion <> 6 Hacer
        Escribir "";
        Escribir "============== MENU DE VECTORES ==============";
        Escribir "1. Llenar Vector A (Aleatorio)";
        Escribir "2. Llenar Vector B (Aleatorio)";
        Escribir "3. Llenar Vector C con la suma (A + B)";
        Escribir "4. Llenar Vector C con la resta (B - A)";
        Escribir "5. Mostrar Vector A, B, o C";
        Escribir "6. Salir";
        Escribir "==============================================";
        Escribir "Ingrese su opción:";
        Leer opcion;
        
        Segun opcion Hacer
            
                Para i <- 0 Hasta N-1 Con Paso 1 Hacer
                    vectorA[N] <- Aleatorio(0, 2 * valor_max) - valor_max; 
                FinPara
                vectorA_lleno <- Verdadero;
                Escribir "Vector A llenado correctamente con números aleatorios [-100, 100].";
                
		
                Para i <- 0 Hasta N-1 Con Paso 1 Hacer
                    vectorB[N] <- Aleatorio(0, 2 * valor_max) - valor_max; 
                FinPara
                vectorB_lleno <- Verdadero;
                Escribir "Vector B llenado correctamente con números aleatorios [-100, 100].";
                
                Si vectorA_lleno Y vectorB_lleno Entonces
                    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
                        vectorC[N] <- vectorA[N] + vectorB[N]; // C = A + B
                    FinPara
                    Escribir "Vector C llenado con la suma de A + B (elemento a elemento).";
                Sino
                    Escribir "ERROR: Los vectores A y B deben estar llenos primero (Opciones 1 y 2).";
                FinSi
                
                Si vectorA_lleno Y vectorB_lleno Entonces
                    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
                        vectorC[N] <- vectorB[N] - vectorA[N]; // C = B - A
                    FinPara
                    Escribir "Vector C llenado con la resta de B - A (elemento a elemento).";
                Sino
                    Escribir "ERROR: Los vectores A y B deben estar llenos primero (Opciones 1 y 2).";
                FinSi
                
                Escribir "¿Qué vector desea mostrar (A, B o C)?";
                Leer vector_a_mostrar;
                
                Segun Mayusculas(vector_a_mostrar) Hacer 
                    "A":
                        Si vectorA_lleno Entonces
                            MostrarVector(vectorA, N, "A");
                        Sino
                            Escribir "ERROR: El Vector A no ha sido llenado (Opción 1).";
                        FinSi
                    "B":
                        Si vectorB_lleno Entonces
                            MostrarVector(vectorB, N, "B");
                        Sino
                            Escribir "ERROR: El Vector B no ha sido llenado (Opción 2).";
                        FinSi
                    "C":
                        MostrarVector(vectorC, N, "C"); 
                        
                    De Otro Modo:
                        Escribir "Opción de vector inválida. Debe ser A, B o C ";
                FinSegun
                
                Escribir "Saliendo del programa. ¡Adiós!";
                
            De Otro Modo:
                Escribir "Opción inválida. Por favor, ingrese un número del 1 al 6.";
                
        FinSegun
    FinMientras
FinAlgoritmo

SubProceso MostrarVector(vec Por Referencia, tam, nombre)
    Definir j Como Entero;
    Escribir "--- Contenido del Vector ", nombre, " (Tamaño ", tam, ") ---";
    Para j <- 0 Hasta tam-1 Con Paso 1 Hacer
        Escribir "Posición ", j, ": ", vec[j];
    FinPara
FinSubProceso
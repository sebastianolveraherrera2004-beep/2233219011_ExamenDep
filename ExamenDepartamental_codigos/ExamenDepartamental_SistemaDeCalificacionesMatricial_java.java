package proyecto_integrador;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.IOException;
public class ExamenDepartamental_SistemaDeCalificacionesMatricial {
    public static boolean validarNombre(String texto) {
        if (texto == null || texto.trim().equals("")) {
            return false;
        }
        for (int i = 0; i < texto.length(); i++) {
            char caracter = texto.charAt(i);

            if (caracter >= '0' && caracter <= '9') {
                return false;
            }
        }
        return true;
    }
    public static boolean validarCalificacion(String texto, int rangoMax) {
        if (texto == null || texto.trim().equals("")) {
           return false;
        }
        for (int i = 0; i < texto.length(); i++) {
            char caracter = texto.charAt(i);

            if (caracter < '0' || caracter > '9') {
                return false;
            }
        }
        int numero = Integer.parseInt(texto);
        if (numero < 1 || numero > rangoMax) {
            return false;
        }
        return true;
    }
    public static double promedioAlumno(double[][] calificaciones, int fila) {
        return (calificaciones[fila][0] + calificaciones[fila][1]) / 2;
    }
    public static double promedioGeneral(double[][] calificaciones, int n) {
        double suma = 0;
        for (int i = 0; i < n; i++) {
            suma = suma + calificaciones[i][0];
            suma = suma + calificaciones[i][1];
        }
        return suma / (n * 2);
    }
    public static double promedioAsignatura(double[][] calificaciones, int n, int columna) {
        double suma = 0;
        for (int i = 0; i < n; i++) {
            suma = suma + calificaciones[i][columna];
        }
        return suma / n;
    }
    public static void main(String[] args) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
        int n;
        int opcion;
        int rangoMax;
        String textoCalificacion;
        System.out.println("Sistema de Calificaciones Matricial");
        do {
            System.out.println("Ingrese el numero de alumnos");
            n = Integer.parseInt(br.readLine());
        } while (n <= 0);
        do {
            System.out.println("Elige el rango de calificaciones");
            System.out.println("1. De 1 al 10");
            System.out.println("2. De 1 al 100");
            opcion = Integer.parseInt(br.readLine());
        } while (opcion != 1 && opcion != 2);
        if (opcion == 1) {
            rangoMax = 10;
        } else {
            rangoMax = 100;
        }
        String[] nombres = new String[n];
        double[][] calificaciones = new double[n][2];
        for (int i = 0; i < n; i++) {
            do {
                System.out.println("Ingrese nombre del alumno " + (i + 1));
                nombres[i] = br.readLine();
                if (validarNombre(nombres[i]) == false) {
                    System.out.println("Error, el nombre no es correcto");
                }
            } while (validarNombre(nombres[i]) == false);
            for (int j = 0; j < 2; j++) {
                do {
                    System.out.println("Ingrese calificacion de asignatura " + (j + 1));
                    textoCalificacion = br.readLine();
                    if (validarCalificacion(textoCalificacion, rangoMax) == false) {
                        System.out.println("Error, el valor no es correcto");
                    }
                } while (validarCalificacion(textoCalificacion, rangoMax) == false);
                calificaciones[i][j] = Double.parseDouble(textoCalificacion);
            }
        }
        System.out.println();
        System.out.println("Nombre      Asig1      Asig2      Promedio");
        for (int i = 0; i < n; i++) {
            System.out.println(
                nombres[i] + "      " +
                calificaciones[i][0] + "      " +
                calificaciones[i][1] + "      " +
                promedioAlumno(calificaciones, i)
            );
        }
        System.out.println();
        System.out.println("Promedio general del grupo: " + promedioGeneral(calificaciones, n));
        System.out.println("Promedio asignatura 1: " + promedioAsignatura(calificaciones, n, 0));
        System.out.println("Promedio asignatura 2: " + promedioAsignatura(calificaciones, n, 1));
    }
}
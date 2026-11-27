import java.util.Scanner;

//Solicite al usuario un número que represente el mes e imprima su nombre. 

public class Ej09 {
    public static void main(String[] arg) {
        Scanner tec = new Scanner(System.in);
        int num;
        String meses = "";
        System.out.print("ingrese numero del mes: ");
        num = tec.nextInt();
        
        if (num >= 1 && num <= 12) {
            switch (num) {
                case 1:
                    meses = "Enero";
                    break;
                case 2:
                    meses = "Febrero";
                    break;
                case 3:
                    meses = "Marzo";
                    break;
                case 4:
                    meses = "Abril";
                    break;
                case 5:
                    meses = "Mayo";
                    break;
                case 6:
                    meses = "Junio";
                    break;
                case 7:
                    meses = "Julio";
                    break;
                case 8:
                    meses = "Agosto";
                    break;
                case 9:
                    meses = "Septiembre";
                    break;
                case 10:
                    meses = "Octubre";
                    break;
                case 11:
                    meses = "Noviembre";
                    break;
                case 12:
                    meses = "Diciembre";
                    break;
                } System.out.print(meses);
        } else {
            System.out.println("Ese mes no existe");
        }
    
    }

}
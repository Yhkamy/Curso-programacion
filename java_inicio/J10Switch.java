public class J10Switch {
    public void main() {
        int valor = 2;
        switch(valor) {
            case 1: 
                System.out.println("Uno");
                break;
            case 2: 
                System.out.println("Dos");
            case 3: 
                System.out.println("Tres");
            case 4: 
                System.out.println("Cuatro");
            case 5: 
                System.out.println("Cinco");
            default:
                System.out.println("Otro valor");
        }
        //aqui
    }
}

// switch expresion
    dia = switch(mes) {
        case 1, 3, 5, 7, 8, 10, 12 -> 31;
        case 4, 6, 9, 11 -> 30;
        case 2 -> 28;
        default -> 0;
    };
}
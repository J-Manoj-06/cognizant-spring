package DataStructureAndAlgorithms.ECommercePlatformSearch;

import java.util.Arrays;
import java.util.Comparator;
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Product[] products = {

                new Product(101, "Laptop", "Electronics"),
                new Product(102, "Mouse", "Electronics"),
                new Product(103, "Keyboard", "Electronics"),
                new Product(104, "Shoes", "Fashion"),
                new Product(105, "Watch", "Accessories")

        };

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter Product Name : ");
        String search = sc.nextLine();

        System.out.println("\n------ Linear Search ------");

        Product linearResult = LinearSearch.search(products, search);

        if (linearResult != null) {
            linearResult.display();
        } else {
            System.out.println("Product Not Found");
        }

        Arrays.sort(products, Comparator.comparing(p -> p.productName));

        System.out.println("\n------ Binary Search ------");

        Product binaryResult = BinarySearch.search(products, search);

        if (binaryResult != null) {
            binaryResult.display();
        } else {
            System.out.println("Product Not Found");
        }

        sc.close();
    }
}
package DataStructureAndAlgorithms.ECommercePlatformSearch;

public class LinearSearch {

    public static Product search(Product[] products, String name) {

        for (Product product : products) {

            if (product.productName.equalsIgnoreCase(name)) {
                return product;
            }

        }

        return null;
    }

}
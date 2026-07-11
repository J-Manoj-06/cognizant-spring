package DataStructureAndAlgorithms.FinancialForecasting;

public class Main {

    public static void main(String[] args) {

        double currentAmount = 10000;
        double growthRate = 0.10;
        int years = 5;

        double result = Forecast.futureValue(currentAmount, growthRate, years);

        System.out.println("Future Value = " + result);

    }

}
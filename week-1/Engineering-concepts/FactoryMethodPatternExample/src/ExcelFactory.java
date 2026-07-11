package FactoryMethodPatternExample.src;

public class ExcelFactory extends DocumentFactory {
    @Override
    public Document createDocument(){
        return new ExcelDocument();
    }
}

public class ClassWithConstructor {
    public String name;
    public Integer counter;
    
    // Constructor accepting parameters
    public ClassWithConstructor(String name, Integer counter) {
        this.name = name;
        this.counter = counter;
        System.debug('Constructor executed with Name: ' + name + ', Number: ' + counter);
        
        // Call a method and pass parameters
        method1(name, counter);
    }

    // Method that processes parameters
    public static void method1(String inputName, Integer inputNumber) {
        System.debug('Executing business logic for: ' + inputName + ' with Number: ' + inputNumber);
    }
}
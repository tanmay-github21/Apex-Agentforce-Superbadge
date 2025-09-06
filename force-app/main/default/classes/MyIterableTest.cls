@IsTest
public class MyIterableTest {
    @isTest
    public static void testIterableForLoop(){
        List<string> strings= new list<string>{'Hello','World'};
        test.startTest();
        MyIterable mi= new myIterable(strings);
        for(String s: mi){
            System.debug(s);
        }
        test.stopTest();
    }    
}
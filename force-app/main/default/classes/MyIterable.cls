public class MyIterable implements Iterable<string> {
    private list<string> strings;
    public MyIterable(List<string> strings){
        this.strings=strings;
        system.debug('Strings passed are'+'\t'+strings[0]);
        strings.iterator();
    }
    public Iterator<String> iterator(){
        System.debug('Iterator Method Etry');
        return strings.iterator();
    }
    
    
}
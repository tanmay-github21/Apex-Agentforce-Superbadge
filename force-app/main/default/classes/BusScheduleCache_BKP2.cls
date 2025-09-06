/*This class has been created to clear the 2nd Unit in the Trailhead Module - Platform Cache Basics*/
public class BusScheduleCache_BKP2 {
    private cache.orgPartition part; 
    /*cache.orgPartition orgPartition;*/
    Public BusScheduleCache_BKP2(){
        /*orgPartition=getPartiiton();*/
        part= Cache.org.getPartition('local.BusSchedule');
        SYstem.debug('Cache Found');
    }
    public void putSchedule(string busLine, time[] schedule){
        if(!part.contains(busLine))
        {
            System.debug('Checking if the passed paramters is there in the cache or not');
            part.put(busLine,schedule); 
            String busValue_Inserted=(String)Cache.org.get('part'); 
            System.debug('Cache didnt had the value and value inserted in cache'+'\n'+
                        'Value Inserted'+'\t'+busValue_Inserted); 
        }
        
    }
}
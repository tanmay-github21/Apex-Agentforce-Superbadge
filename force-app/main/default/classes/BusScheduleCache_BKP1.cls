/*This class has been created to clear the 2nd Unit of the Platform Cache Basics Trailhead Module*/
public class BusScheduleCache_BKP1 {
    private cache.orgPartition part;
    public BusScheduleCache_BKP1(){
        part= new cache.orgPartition('local.BusSchedule'); 
    }
    
    public void putSchedule(string busLine, time[] schedule){
        if(part!=null){
            System.debug('Got the cache');
            part.put(busLine,schedule);
            SYstem.debug('Value Inserted Into Cache');
        }
    }
    public Time[] getSchedule(string busLine){
        Time[] timeList=new List<time>();
        Object getValue=part.get(busLine);
        SYstem.debug('Get Value'+'\t'+getValue);
        if(getValue!=NUll){
            
        }
        return null;
    }
}
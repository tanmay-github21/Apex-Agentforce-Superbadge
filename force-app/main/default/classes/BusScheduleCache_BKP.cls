/*This class has been created to clear the 2nd Unit of the Platform Cache Basics Trailhead Module*/
public class BusScheduleCache_BKP {
    private Cache.orgPartition part;
    public BusScheduleCache_BKP(){
        part=Cache.org.getPartition('local.BusSchedule');
        SYstem.debug('Successfully got cache partion');
    } 
    public void putSchedule(String busLine,Time[] schedule){
        SYstem.debug('Before inserting values');
        //part.put('456',new List<time>{time.newInstance(10,0,0,0), time.newInstance(11,0,0,0)});
        //part.put(busLine,schedule);
        string capString=busLine;
        time[] timeArray=schedule;
        //part.put(capString,new List<time>{});
        part.put(capString,timeArray);
        //part.get('capString').putAll(timeArray);
        SYstem.debug('Values inserted successfully');
        String checkValue= (string)part.get(busLine);
        system.debug('Check Value'+'\t'+checkValue);
    } 
    
    public time[] getSchedule(String busLine){
        String checkValue1= (string)part.get(busLine);
        system.debug('Check Value'+'\t'+checkValue1);
        if(checkValue1!=null)
        {
            SYstem.debug('Entered into the get method');
            time[] busSchedule= (time[])part.get(busLine);
            System.debug('From get method'+'\t'+busSchedule);
            return busSchedule; 
        }
        else{
            System.debug('Entered into else block');
            return new List <time>{time.newInstance(8,0,0,0), time.newInstance(17,0,0,0)};
        }
    } 
        
}
/*This class has been created to clear the 2nd Unit in the Trailhead Module - Platform Cache Basics*/
public class BusScheduleCache {
    private cache.orgPartition part; 
    string busName;
    public BusScheduleCache(){
        part=Cache.org.getPartition('local.BusSchedule');
    }
    public void putSchedule(string busLine, time[] schedule){
        busName=busLine; 
        System.debug(busName);
        if(!part.contains(busName)){
            for(time t: schedule)
            {
                part.put(busName,t); 
                SYstem.debug(t);
            }
        }
    }
    public time[] getSchedule(string busLine){
        time[] schedule= (time[])part.get(busline);
        if(schedule!=null)
        {
            SYstem.debug('Time isnt null'+'\t'+schedule);
            return schedule;
        }
        else {
            System.debug('Returned time is null putting default value');
            return new List <time>{time.newInstance(8,0,0,0), time.newInstance(17,0,0,0)};
        }
    }
}
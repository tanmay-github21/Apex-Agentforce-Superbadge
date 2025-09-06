/*Created for the trailhead Database &.NEt basics module*/
trigger AccountTrigger on Account (before insert) {
    List<account>triggerAccounts=new List<Account>();
    if(trigger.isInsert && trigger.isBefore)
    {
        AccountTriggerHandler.CreateAccounts(trigger.New); 
    }
}
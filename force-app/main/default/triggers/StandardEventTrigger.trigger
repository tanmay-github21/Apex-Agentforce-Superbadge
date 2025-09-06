trigger StandardEventTrigger on BatchApexErrorEvent (after insert) {
    set<id> idset= new set <ID>(); 
    list<Error_Log__c>errors=new list<Error_Log__c>(); 
    for(BatchApexErrorEvent be: trigger.new){
        //idset.add(be.AsyncApexJobId);
        /*v1=be.message;
        v2=be.asyncApexJobId;be
        v3=be.phase;
        v4=be.eventUuid; 
        values.addAll(new list<string>{v1,v2,v3,v4}); */ 
        system.debug('Error Message'+'\t'+be.Message+'\n'+
                    'Job ID'+'\t'+be.AsyncApexJobId+'\n'+
                    'Phase'+'\t'+be.Phase+'\n'+
                    'Location'+'\t'+be.ReplayId+'\n'+
                    'Request ID'+'\t'+be.RequestId+'\n'+
                    'UUID'+'\t'+be.EventUuid+'\n'+
                    'createddate'+'\t'+be.CreatedDate+'\n'+
                    'createdBy'+'\t'+be.CreatedById
                    );
        errors.add(new error_log__c(name=be.AsyncApexJobId,
                                   stackTrace__c=be.StackTrace,
                                   job_Scope__c=be.jobscope,
                                   type__c=be.exceptionType,
                                   message__c=be.Message,
                                   Async_Job_Id__c=be.AsyncApexJobId,
                                   location__c=be.Phase,
                                   Event_Triggered__c=be.EventUuid,
                                   Replay_ID__c=be.ReplayId,
                                   Request_ID__c=be.RequestId));
        }insert errors;
    
}
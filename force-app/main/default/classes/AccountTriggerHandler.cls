/*Created for the trailhead Database &.NEt basics module*/
public class AccountTriggerHandler {
    public static void CreateAccounts(List<account>passedAccounts){
        List<account> matchedAccounts=new List<account>();
        List<account> wrongAccounts=new List<account>();
        for(Account temp:passedAccounts)
        {
            if(temp.shippingState != temp.billingState){
                matchedAccounts.add(new account(name=temp.name, billingState=temp.BillingState, shippingState=temp.billingState));
            }
        }
        insert matchedAccounts;
        System.debug('Accounts inserted'+'\t'+matchedAccounts.size());
    }    
}
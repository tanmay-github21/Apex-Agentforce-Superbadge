/*Created for the trailhead Database &.NEt basics module*/
public class AccountUtils {
    
    public static List<account> accountsByState(string state)
    {
        string passed=state;
        list<account>accounts=new list<account>([Select Name,ID from account where BillingState=:passed]);
        return accounts;
    }
}
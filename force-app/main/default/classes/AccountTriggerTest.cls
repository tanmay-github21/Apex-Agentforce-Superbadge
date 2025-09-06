/*Created for the trailhead Database &.NEt basics module*/
@isTest
private class AccountTriggerTest {
    @isTest static void verifyAccountsInBulk(){
        List<account>checkAccounts= new list<account>();
        for(Integer counter=0; counter<200; counter++)
        {
            checkAccounts.add(new account(name='Test'+counter,billingState='CA', shippingState='OR'));
        }
        test.startTest();
        insert checkAccounts; 
        System.debug('Test accounts inserted');
        test.stopTest();
        list<account>verifiedAccount=[Select name from account where shippingState='CA'];
        System.assertEquals(200,verifiedAccount.size(),'Expected count and received count do not match');
    }
}
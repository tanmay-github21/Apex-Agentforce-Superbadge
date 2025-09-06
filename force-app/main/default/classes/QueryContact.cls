/*This class has been built to clear the PD-1 Winter-24 Maintenance Schedule*/
public class QueryContact {

    public static ID getContactID(String lName, String title)
    {
        System.debug('Entered into the first method');
        try{
              System.debug('try block');
              Contact myContact= Database.query('Select lastName, title from Contact WHERE lastName=:lName AND title=:title');
              System.debug(myContact.Id);
              return myContact.Id;	
        } //end of try block in the first method 
        Catch(Exception e)
        {
            return null; 
        }
    } //end of first method
    public static ID getContactIDWithBinds (map<String,Object>bindVars)
    {
        string query='Select ID, lastname, firstName from Contact WHERE lastName=:lName and title=: title LIMIT 1';
        list<contact> contacts=database.queryWithBinds(query,bindVars,accesslevel.User_Mode);
        return contacts[0].Id; 
         
       
    }
}
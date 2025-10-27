/*
Class Name: SyncContacts
Created On: 27 October 2025
Purpose   : This is to sync the Contacts from Org-A into Org-B
*/

public with sharing class SyncContacts {
    
    public static final String endPoint = 'callout:Org_A/services/apexrest/Contact/';
    
    /*
     	MethodName: runSync
		Purpose   : This is to perform the Contacts sync based on the Email value
	*/
    @AuraEnabled(cacheable = true)
    public static void runSync(){
        try{
            List<Contact> conToSync = [SELECT Id,FirstName,LastName,LeadSource,Title,Email FROM Contact WHERE Email = 'test@test.com' LIMIT 1];
            
            Http http = new Http();
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endPoint);
            req.setMethod('POST');
            req.setHeader('Content-Type', 'application/json');
            req.setBody(JSON.serialize(conToSync));
            HttpResponse res = http.send(req);
            if(res.getStatusCode() != 200){
                throw new AuraHandledException(res.getBody());
            }
            if(res.getStatusCode() == 200){
                system.debug(res.getBody());
            }
        }
        catch(AuraHandledException exe){
            system.debug(exe.getMessage());
        }
    }
}
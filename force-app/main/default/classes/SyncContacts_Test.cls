/*
Class Name: SyncContacts_Test
Created On: 27 October 2025
Purpose   : This is to cover the Apex code coverage for 'SyncContacts' Apex class
*/
@isTest
public class SyncContacts_Test {
    
    /*
     	MethodName: MockHttpResponseGenerator
		Purpose   : This is to generate the success Callout
	*/
    private class MockHttpResponseGenerator implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            HttpResponse res = new HttpResponse();
            res.setStatusCode(200);
            res.setBody('{"message":"Success"}');
            return res;
        }
    }
    
    /*
     	MethodName: MockHttpResponseError
		Purpose   : This is to generate the error Callout
	*/
    private class MockHttpResponseError implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            HttpResponse res = new HttpResponse();
            res.setStatusCode(400);
            res.setBody('{"message":"Error syncing contacts"}');
            return res;
        }
    }
    
    /*
     	MethodName: testRunSync_Success
		Purpose   : This is to sync the data for positive scenario
	*/
    @isTest
    static void testRunSync_Success() {
        Contact c = new Contact(FirstName='Test',LastName='User',Email='test@test.com');
        insert c;
        
        Test.setMock(HttpCalloutMock.class, new MockHttpResponseGenerator());
        
        Test.startTest();
        SyncContacts.runSync();
        Test.stopTest();
    }
    
    /*
     	MethodName: testRunSync_Error
		Purpose   : This is to sync the data for positive scenario
	*/
    @isTest
    static void testRunSync_Error() {
        Contact c = new Contact(FirstName='Test',LastName='User',Email='test@test.com');
        insert c;
        
        Test.setMock(HttpCalloutMock.class, new MockHttpResponseError());
        Test.startTest();
        SyncContacts.runSync();
        Test.stopTest();
    }
}
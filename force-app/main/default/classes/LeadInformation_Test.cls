/*
Class Name: LeadInformation_Test
Created On: 26 October 2025
Purpose   : This is to cover the Apex code coverage for 'LeadInformation' Apex class
*/

@isTest
public without sharing class LeadInformation_Test {
	
    /*
     	MethodName: createTestData
		Purpose   : This is to create the Test Data to utilize the data in the below test methods
	*/
    @TestSetup static void createTestData(){
        
        List<Lead> createLeadRecs = new List<Lead>();
        
        Lead leadRec_1  	 = new Lead();
        leadRec_1.LastName 	 = 'LastName';
        leadRec_1.Company 	 = 'Company';
        leadRec_1.Email 	 = 'TestEmail@gmail.com';
        leadRec_1.LeadSource = 'Web';
        createLeadRecs.add(leadRec_1);
        
        insert createLeadRecs;
    }
    
    /*
     	MethodName: getLeadsWithNoParams
		Purpose   : This is to return the data so that, there are no Params are passed
	*/
    @isTest static void getLeadsWithNoParams(){
        Map<String, Object> leadData = LeadInformation.getLeadRecords('','',1,1);
        system.assert(leadData.get('totalLeads') == 1);
    }
    
    /*
     	MethodName: getLeadsWithLeadName
		Purpose   : This is to return the data which matches with the Lead's Name
	*/
    @isTest static void getLeadsWithLeadName(){
        Map<String, Object> leadData = LeadInformation.getLeadRecords('Name','',1,1);
        system.assert(leadData.get('totalLeads') == 1);
    }
    
    /*
     	MethodName: getLeadsWithSource
		Purpose   : This is to return the data which matches with the Lead's Source
	*/
    @isTest static void getLeadsWithSource(){
        Map<String, Object> leadData = LeadInformation.getLeadRecords('','Web',1,1);
        system.assert(leadData.get('totalLeads') == 1);
    }
    
    /*
     	MethodName: getLeadsWithParams
		Purpose   : This is to return the data which matches with the Lead's Source and Lead's Name
	*/
    @isTest static void getLeadsWithParams(){
        Map<String, Object> leadData = LeadInformation.getLeadRecords('Name','Web',1,1);
        system.assert(leadData.get('totalLeads') == 1);
    }
    
    /*
     	MethodName: getLeadsWithParamsButNoData
		Purpose   : This is to return the Zero leads as we didn't created the leads with the given Lead's Source and Lead's Name criteria
	*/
    @isTest static void getLeadsWithParamsButNoData(){
        Map<String, Object> leadData = LeadInformation.getLeadRecords('Name','Others',1,1);
        system.assert(leadData.get('totalLeads') == 0);
    }
    
    /*
     	MethodName: errorHandling
		Purpose   : This is to create an Exception so that, we can handle the Exception scenario in the Apex class
	*/
    @isTest static void errorHandling(){
        Map<String, Object> leadData = LeadInformation.getLeadRecords('@gmail.com','',0,0);
        String exeMsg = (String)leadData.get('exceptionInformation');
        system.debug(exeMsg == 'Divide by 0');
    }
}
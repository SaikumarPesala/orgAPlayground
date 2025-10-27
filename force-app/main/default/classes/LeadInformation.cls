/*
Class Name: LeadInformation
Created On: 26 October 2025
Purpose   : This is to display the Leads Information on 'LeadsInformationOnHomePage' LWC Component
*/

public with sharing class LeadInformation {
	
    /*
     	MethodName: getLeadRecords
		Purpose   : This is to return the data in the for of Map about the Lead records that are present in the Org
	*/
    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getLeadRecords(String leadName, String leadSource, Integer pageNumber, Integer noOfRecsPerPage){
        
        Map<String, Object> dataToReturn = new Map<String, Object>();
        
        try{
            String query = 'SELECT Id,Name,Company,Email,Industry,Phone,Rating,Status FROM Lead';
    
            if(leadSource != '' && leadName ==''){
                query = query + ' WHERE LeadSource = \'' + String.escapeSingleQuotes(leadSource) + '\' ';
            }
            else if(leadSource == '' && leadName !=''){
                query = query + ' WHERE Name LIKE \'%' + String.escapeSingleQuotes(leadName) + '%\'';
            }
            else if(leadSource != '' && leadName !=''){
                query = query + ' WHERE LeadSource = \'' + String.escapeSingleQuotes(leadSource) + '\''+' AND Name LIKE \'%' + String.escapeSingleQuotes(leadName) + '%\'';
            }
            else{
    
            }
            Integer offsetVal = (pageNumber - 1) * noOfRecsPerPage;
            
            List<Lead> leadRecs = Database.query(query + ' LIMIT : noOfRecsPerPage OFFSET :offsetVal');
            List<Lead> totalLeadRecs = Database.query(query);
            
            Integer totalPages = (Integer)Math.ceil(totalLeadRecs.size() / (Decimal)noOfRecsPerPage);
            dataToReturn.put('leadsData', leadRecs);
            dataToReturn.put('totalLeads', totalLeadRecs.size());
            dataToReturn.put('totalPages', totalPages);
        }
        catch (Exception exe){
            dataToReturn.put('exceptionInformation', exe.getMessage()); 
        }        
        
        return dataToReturn;
    }
}
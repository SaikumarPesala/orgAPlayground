import { LightningElement, track, wire } from 'lwc';
import getLeadRecords from '@salesforce/apex/LeadInformation.getLeadRecords';
import runContactSync from '@salesforce/apex/SyncContacts.runSync';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
const columns = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Company', fieldName: 'Company'},
    { label: 'Email', fieldName: 'Email', type: 'email' },
    { label: 'Industry', fieldName: 'Industry' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Rating', fieldName: 'Rating' },
    { label: 'Status', fieldName: 'Status' }
];
const DEBOUNCE_DELAY = 1000;
export default class LeadsInformationOnHomePage extends LightningElement {
    debounceTimeout;
    @track options = [
            { label: 'Web', value: 'Web'},
            { label: 'Phone Inquiry', value: 'Phone Inquiry'},
            { label: 'Partner Referral', value: 'Partner Referral'},
            { label: 'Purchased List', value: 'Purchased List'},
            { label: 'Other', value: 'Other'},
            { label: '--None--', value: ''}
        ];
    @track columns = columns;
    @track data = [];
    @track leadName = '';
    @track leadSource = '';
    @track totalRecords = 0;
    @track totalPages = 0;
    @track pageNum = 1;
    @track noOfRecs = 10;
    @track isPrevDisabled = true;
    @track isNextDisabled = false;
    @track showSpinner = true;
    @track exceptionMsg = '';
    @track showDataTable = false;

    resetData(){
        this.showSpinner = true;
        this.data = [];
        this.totalRecords = 0;
        this.totalPages = 0;
        this.pageNum = 1;
        this.isPrevDisabled = true;
        this.isNextDisabled = false;
    }

    @wire(getLeadRecords, {leadName: '$leadName', leadSource: '$leadSource', pageNumber : '$pageNum', noOfRecsPerPage: '$noOfRecs'})
    wiredLeads({ data, error }){
        this.showSpinner = false;
        if(data){
            this.data = data.leadsData;
            this.totalRecords = data.totalLeads;
            this.totalPages = data.totalPages;
            this.showDataTable = true;
            if(data.totalPages == 1){
                this.isNextDisabled = true;
            }
            if(data.exceptionInformation){
                this.showDataTable = false;
                const event = new ShowToastEvent({
                title: 'Error!',
                message: data.exceptionInformation,
                variant: 'error',
                mode: 'dismissable'
                });
                this.dispatchEvent(event);
            }
        }
        if(error){
            console.error(error)
        }
    }
    
    inputHandler(event){
        this.resetData();
        const inputValue = event.target.value;

        if (this.debounceTimeout) {
            clearTimeout(this.debounceTimeout);
        }

        this.debounceTimeout = setTimeout(() => {
            this.leadName = inputValue;
        }, DEBOUNCE_DELAY);
    }

    handleSourceFilter(event){
        this.resetData();
        this.leadSource = event.detail.value
    }

    numberHandler(event){
        this.resetData();
        const inputValue = event.target.value;

        if (this.debounceTimeout) {
            clearTimeout(this.debounceTimeout);
        }

        this.debounceTimeout = setTimeout(() => {
            this.noOfRecs = inputValue;
        }, DEBOUNCE_DELAY);
    }

    handleNext(){
        this.isPrevDisabled = false;
        if(this.pageNum < this.totalPages) {
            this.pageNum++;
        }
        if(this.pageNum === this.totalPages) {
            this.isNextDisabled = true;
        }
    }

    handlePrev(){
        this.isNextDisabled = false;
        if(this.pageNum > 1) {
            this.pageNum--;
        }
        if(this.pageNum === 1) {
            this.isPrevDisabled = true;
        }
    }

    handleSync(){
        runContactSync()
            .then(result => {
                console.log('result', result);
                const event = new ShowToastEvent({
                    title: 'Success!',
                    message: 'Contacts Synced Successfully',
                    variant: 'success',
                    mode: 'dismissable'
                });
                this.dispatchEvent(event);
            })
            .catch(error => {
                console.error(error)});
    }
}
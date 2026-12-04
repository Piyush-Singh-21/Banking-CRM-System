import { LightningElement,track,wire} from 'lwc';
import { gql, graphql, refreshGraphQL } from 'lightning/uiGraphQLApi';
const COLUMNS = [
    { label: 'First Name', fieldName: 'FirstName', type: 'text' },
    { label: 'Last Name', fieldName: 'LastName', type: 'text' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Title', fieldName: 'Title', type: 'text' },
    { label: 'Email', fieldName: 'Email', type: 'email' }
];
export default class Accountdatatable extends LightningElement {
    columns = COLUMNS;
    @track contactsData;
}
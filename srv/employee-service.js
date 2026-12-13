import cds from '@sap/cds';
import { registerPRLogic } from './lib/pr-logic.js';

export default class EmployeeService extends cds.ApplicationService {
    async init() {
        registerPRLogic(this);
        return super.init();
    }
}
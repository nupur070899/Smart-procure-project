import cds from '@sap/cds';
import { registerPRLogic } from './lib/pr-logic.js';
import { logStatusChange } from './lib/history.js';
import { reserveBudget } from './lib/budget.js';

const { SELECT, UPDATE } = cds.ql;

export default class EmployeeService extends cds.ApplicationService {
    async init() {
        registerPRLogic(this);

        const { PurchaseRequisitions } = this.entities;

        this.on('submit', PurchaseRequisitions, async (req) => {
            const pr = await SELECT.one.from(req.subject)
                .columns('ID', 'prNumber', 'status_code', 'department_ID', 'totalAmount');

            if (!pr) {
                return req.reject(404, 'Purchase requisition not found');
            }
            if (pr.status_code !== 'DRAFT') {
                return req.reject(409, `Only DRAFT requests can be submitted (current status: ${pr.status_code})`);
            }

            await reserveBudget(req, pr.department_ID, pr.totalAmount);

            await UPDATE(req.subject).with({ status_code: 'SUBMITTED' });
            await logStatusChange(pr.ID, 'DRAFT', 'SUBMITTED', 'Submitted for approval');

            req.notify(`${pr.prNumber} has been submitted for approval`);

            return SELECT.one.from(req.subject);
        });

        return super.init();
    }
}
import cds from '@sap/cds';
import { logStatusChange } from './lib/history.js';
import { consumeBudget } from './lib/budget.js';

const { SELECT, UPDATE } = cds.ql;

export default class ProcurementService extends cds.ApplicationService {
    async init() {
        const { PurchaseRequisitions } = this.entities;

        this.on('markOrdered', PurchaseRequisitions, async (req) => {
            const pr = await SELECT.one.from(req.subject)
                .columns('ID', 'prNumber', 'status_code', 'department_ID', 'totalAmount');

            if (!pr) {
                return req.reject(404, 'Purchase requisition not found or not approved');
            }
            if (pr.status_code !== 'APPROVED') {
                return req.reject(409, `Only APPROVED requests can be ordered (current status: ${pr.status_code})`);
            }

            await UPDATE(req.subject).with({ status_code: 'ORDERED' });
            await consumeBudget(pr.department_ID, pr.totalAmount);
            await logStatusChange(pr.ID, 'APPROVED', 'ORDERED', 'Marked as ordered by procurement');

            req.notify(`${pr.prNumber} has been marked as ordered`);
        });

        return super.init();
    }
}
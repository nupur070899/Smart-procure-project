import cds from '@sap/cds';
import { logStatusChange } from './lib/history.js';
import { releaseBudget } from './lib/budget.js';

const { SELECT, UPDATE } = cds.ql;

export default class ManagerService extends cds.ApplicationService {
    async init() {
        const { PurchaseRequisitions } = this.entities;

        this.on('approve', PurchaseRequisitions, async (req) => {
            const pr = await SELECT.one.from(req.subject).columns('ID', 'prNumber', 'status_code');

            if (!pr) {
                return req.reject(404, 'Purchase requisition not found or not awaiting approval');
            }
            if (pr.status_code !== 'SUBMITTED') {
                return req.reject(409, `Only SUBMITTED requests can be approved (current status: ${pr.status_code})`);
            }

            await UPDATE(req.subject).with({ status_code: 'APPROVED' });
            await logStatusChange(pr.ID, 'SUBMITTED', 'APPROVED', 'Approved by manager');

            req.notify(`${pr.prNumber} has been approved`);
        });

        this.on('reject', PurchaseRequisitions, async (req) => {
            const reason = (req.data.reason || '').trim();

            if (!reason) {
                return req.reject(400, 'A rejection reason is required');
            }

            const pr = await SELECT.one.from(req.subject)
                .columns('ID', 'prNumber', 'status_code', 'department_ID', 'totalAmount');

            if (!pr) {
                return req.reject(404, 'Purchase requisition not found or not awaiting approval');
            }
            if (pr.status_code !== 'SUBMITTED') {
                return req.reject(409, `Only SUBMITTED requests can be rejected (current status: ${pr.status_code})`);
            }

            await UPDATE(req.subject).with({ status_code: 'REJECTED', rejectionReason: reason });
            await releaseBudget(pr.department_ID, pr.totalAmount);
            await logStatusChange(pr.ID, 'SUBMITTED', 'REJECTED', reason);

            req.notify(`${pr.prNumber} has been rejected`);
        });

        return super.init();
    }
}
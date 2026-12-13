import cds from '@sap/cds';

const { SELECT, UPDATE } = cds.ql;

export default class ProcurementService extends cds.ApplicationService {
    async init() {
        const { PurchaseRequisitions } = this.entities;

        this.on('markOrdered', PurchaseRequisitions, async (req) => {
            const pr = await SELECT.one.from(req.subject).columns('status_code');

            if (!pr) {
                return req.reject(404, 'Purchase requisition not found or not approved');
            }
            if (pr.status_code !== 'APPROVED') {
                return req.reject(409, `Only APPROVED requests can be ordered (current status: ${pr.status_code})`);
            }

            await UPDATE(req.subject).with({ status_code: 'ORDERED' });
        });

        return super.init();
    }
}
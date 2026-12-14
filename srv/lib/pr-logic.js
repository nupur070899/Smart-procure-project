import cds from '@sap/cds';
import { logStatusChange } from './history.js';

const { SELECT } = cds.ql;

export function registerPRLogic(srv) {
    const { PurchaseRequisitions } = srv.entities;

    srv.before('CREATE', PurchaseRequisitions, async (req) => {
        // The requester and department come from the logged-in user, never from the client
        const employeeId = req.user?.attr?.employeeId;

        if (employeeId) {
            const { Employees } = cds.entities('smartprocure');
            const employee = await SELECT.one.from(Employees)
                .columns('department_ID')
                .where({ ID: employeeId });

            req.data.requester_ID = employeeId;
            if (employee) {
                req.data.department_ID = employee.department_ID;
            }
        }

        const items = req.data.items || [];

        if (items.length === 0) {
            return req.error(400, 'A purchase requisition needs at least one item');
        }

        let total = 0;

        for (const item of items) {
            if (!(Number(item.quantity) > 0)) {
                return req.error(400, `Item ${item.itemNo}: quantity must be greater than 0`);
            }
            if (Number(item.unitPrice) < 0) {
                return req.error(400, `Item ${item.itemNo}: unit price cannot be negative`);
            }

            const net = Number(item.quantity) * Number(item.unitPrice);
            item.netAmount = Math.round(net * 100) / 100;
            total += item.netAmount;
        }

        req.data.totalAmount = Math.round(total * 100) / 100;

        // Generate the PR number: PR-<year>-<4 digit running number>
        const year = new Date().getFullYear();
        const { PurchaseRequisitions: PRTable } = cds.entities('smartprocure');

        const last = await SELECT.one.from(PRTable)
            .columns('prNumber')
            .where('prNumber like', `PR-${year}-%`)
            .orderBy('prNumber desc');

        const next = last ? Number(last.prNumber.split('-')[2]) + 1 : 1;
        req.data.prNumber = `PR-${year}-${String(next).padStart(4, '0')}`;
    });

    srv.after('CREATE', PurchaseRequisitions, async (result, req) => {
        await logStatusChange(result?.ID ?? req.data.ID, null, 'DRAFT', 'Request created');
    });
}
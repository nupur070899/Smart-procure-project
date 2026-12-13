import cds from '@sap/cds';

export default class EmployeeService extends cds.ApplicationService {
    async init() {
        const { PurchaseRequisitions } = this.entities;

        this.before('CREATE', PurchaseRequisitions, (req) => {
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
        });

        return super.init();
    }
}
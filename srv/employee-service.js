import cds from '@sap/cds';

export default class EmployeeService extends cds.ApplicationService {
    async init() {
        const { PurchaseRequisitions } = this.entities;

        this.before('CREATE', PurchaseRequisitions, (req) => {
            const items = req.data.items || [];
            let total = 0;

            for (const item of items) {
                const net = Number(item.quantity) * Number(item.unitPrice);
                item.netAmount = Math.round(net * 100) / 100;
                total += item.netAmount;
            }

            req.data.totalAmount = Math.round(total * 100) / 100;
        });

        return super.init();
    }
}
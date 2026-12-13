import cds from '@sap/cds';

const { SELECT, UPDATE } = cds.ql;

async function findBudget(departmentId) {
    const { Budgets } = cds.entities('smartprocure');
    const year = new Date().getFullYear();

    const budget = await SELECT.one.from(Budgets)
        .where({ department_ID: departmentId, fiscalYear: year });

    return { Budgets, budget, year };
}

export async function reserveBudget(req, departmentId, amount) {
    const { Budgets, budget, year } = await findBudget(departmentId);

    if (!budget) {
        return req.reject(409, `No budget defined for this department for ${year}`);
    }

    const requested = Number(amount);
    const available = Number(budget.allocatedAmount)
                    - Number(budget.reservedAmount)
                    - Number(budget.consumedAmount);

    if (requested > available) {
        return req.reject(409, `Insufficient budget: requested ${requested}, available ${available}`);
    }

    await UPDATE(Budgets)
        .where({ ID: budget.ID })
        .with({ reservedAmount: { '+=': requested } });
}

export async function releaseBudget(departmentId, amount) {
    const { Budgets, budget } = await findBudget(departmentId);

    if (!budget) return;

    await UPDATE(Budgets)
        .where({ ID: budget.ID })
        .with({ reservedAmount: { '-=': Number(amount) } });
}

export async function consumeBudget(departmentId, amount) {
    const { Budgets, budget } = await findBudget(departmentId);

    if (!budget) return;

    await UPDATE(Budgets)
        .where({ ID: budget.ID })
        .with({
            reservedAmount: { '-=': Number(amount) },
            consumedAmount: { '+=': Number(amount) }
        });
}
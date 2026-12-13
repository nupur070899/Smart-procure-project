import cds from '@sap/cds';

const { INSERT } = cds.ql;

export async function logStatusChange(prId, fromStatus, toStatus, comment) {
    const { PRHistory } = cds.entities('smartprocure');

    await INSERT.into(PRHistory).entries({
        pr_ID: prId,
        fromStatus_code: fromStatus,
        toStatus_code: toStatus,
        comment: comment
    });
}
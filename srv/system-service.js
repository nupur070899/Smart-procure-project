import cds from '@sap/cds';
import pkg from '../package.json' with { type: 'json' };

export default class SystemService extends cds.ApplicationService {
    async init() {
        this.on('ping', () => 'Smart Procure is alive');

        this.on('info', () => ({
            application: 'Smart Procure',
            version: pkg.version,
            environment: process.env.NODE_ENV || 'development',
            timestamp: new Date().toISOString()
        }));

        return super.init();
    }
}


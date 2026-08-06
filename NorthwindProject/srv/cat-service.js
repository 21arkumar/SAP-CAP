const cds = require('@sap/cds');
const log = cds.log();
module.exports = cds.service.impl(async function() {
    this.on('READ', 'products', async (req) => {
        try{
            log.info("this is info log");
            log.warn("this is warn log");
            log.error("this is error log");
            
            const service = await cds.connect.to('Northwind');
            let result = await service.tx(req).run(req.query);
            return result;
        }
        catch(error){
            req.error(500, error);
        }
    });
});
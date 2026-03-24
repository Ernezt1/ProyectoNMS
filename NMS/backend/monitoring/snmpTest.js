const snmp = require("net-snmp");

function testSNMP() {

    const session = snmp.createSession("127.0.0.1", "public");

    const oid = "1.3.6.1.2.1.1.5.0";

    session.get([oid], function (error, varbinds) {

        if (error) {
            console.log("⚠️ SNMP simulado (sin dispositivo real)");
        } else {
            console.log("✅ SNMP OK:", varbinds[0].value.toString());
        }

        session.close();
    });
}

setInterval(testSNMP, 10000);
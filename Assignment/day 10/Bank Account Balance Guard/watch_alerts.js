const { MongoClient } = require("mongodb");

async function watchAlerts() {

    const client = new MongoClient(
        "mongodb://localhost:27017"
    );

    await client.connect();

    const db = client.db("BankDB");

    const collection = db.collection("fraud_alerts");

    const changeStream = collection.watch([
        {
            $match: {
                operationType: "insert"
            }
        }
    ]);

    console.log("Watching fraud alerts...");

    changeStream.on("change", (change) => {

        console.log("New Fraud Alert!");

        console.log(
            "Alert Details:",
            change.fullDocument
        );
    });
}

watchAlerts().catch(console.error);
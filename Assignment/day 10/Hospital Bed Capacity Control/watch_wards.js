const { MongoClient } = require("mongodb");

async function watchWards() {

    const client = new MongoClient(
        "mongodb://localhost:27017"
    );

    await client.connect();

    const db = client.db("HospitalDB");

    const collection = db.collection("ward_alerts");

    const changeStream = collection.watch([
        {
            $match: {
                operationType: "insert",
                "fullDocument.severity": "critical"
            }
        }
    ]);

    console.log("Watching critical ward alerts...");

    changeStream.on("change", (change) => {

        const alert = change.fullDocument;

        console.log("CRITICAL WARD ALERT!");

        console.log("Ward:", alert.ward);

        console.log("Time:", alert.time);

        console.log("Message:", alert.message);
    });
}

watchWards().catch(console.error);
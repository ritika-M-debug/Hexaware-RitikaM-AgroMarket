const { MongoClient } = require("mongodb");

async function watchChanges() {

    const client = new MongoClient(
        "mongodb://localhost:27017"
    );

    await client.connect();

    const db = client.db("RetailDB");

    const collection = db.collection("products");

    const changeStream = collection.watch([
        {
            $match: {
                operationType: "update"
            }
        }
    ]);

    console.log("Watching product price changes...");

    changeStream.on("change", (change) => {

        const updatedFields =
            change.updateDescription.updatedFields;

        if (updatedFields.price !== undefined) {

            console.log("Product ID:",
                change.documentKey._id);

            console.log("New Price:",
                updatedFields.price);

            console.log("Price changed!");
        }
    });
}

watchChanges().catch(console.error);
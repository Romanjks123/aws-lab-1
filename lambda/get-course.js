const { DynamoDBClient, GetItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: "eu-central-1" });

exports.handler = async (event) => {

    const id = event.pathParameters.id;

    const data = await client.send(new GetItemCommand({
        TableName: "courses",
        Key: {
            id: { S: id }
        }
    }));

    return {
        statusCode: 200,
        body: JSON.stringify(data.Item)
    };
};
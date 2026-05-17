const { DynamoDBClient, ScanCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: "eu-central-1" });

exports.handler = async () => {
    const data = await client.send(new ScanCommand({
        TableName: "courses"
    }));

    return {
        statusCode: 200,
        body: JSON.stringify(data.Items)
    };
};
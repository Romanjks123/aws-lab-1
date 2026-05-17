const { DynamoDBClient, PutItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: "eu-central-1" });

exports.handler = async (event) => {

    const body = JSON.parse(event.body);

    await client.send(new PutItemCommand({
        TableName: "courses",
        Item: {
            id: { S: body.id },
            title: { S: body.title },
            authorId: { S: body.authorId }
        }
    }));

    return {
        statusCode: 200,
        body: JSON.stringify("Course saved")
    };
};
const { DynamoDBClient, UpdateItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: "eu-central-1" });

exports.handler = async (event) => {

    const id = event.pathParameters.id;
    const body = JSON.parse(event.body);

    await client.send(new UpdateItemCommand({
        TableName: "courses",
        Key: {
            id: { S: id }
        },
        UpdateExpression: "SET title = :t, authorId = :a",
        ExpressionAttributeValues: {
            ":t": { S: body.title },
            ":a": { S: body.authorId }
        }
    }));

    return {
        statusCode: 200,
        body: JSON.stringify("Course updated")
    };
};

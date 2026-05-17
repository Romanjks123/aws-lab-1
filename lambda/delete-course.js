const { DynamoDBClient, DeleteItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: "eu-central-1" });

exports.handler = async (event) => {

    const id = event.pathParameters.id;

    await client.send(new DeleteItemCommand({
        TableName: "courses",
        Key: {
            id: { S: id }
        }
    }));

    return {
        statusCode: 200,
        body: "Course deleted"
    };
};
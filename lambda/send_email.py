import json

def handler(event, context):
    message = event.get("message", "Alert from DevOps Pipeline")

    print("EMAIL ALERT:")
    print(message)

    return {
        "statusCode": 200,
        "body": json.dumps("Alert processed")
    }


import boto3

def lambda_handler(event, context):
    sns = boto3.client('sns')
    sns.publish(
        PhoneNumber="+91XXXXXXXXXX",
        Message="🚨 ALERT: Pod Crash Detected"
    )
    return {"status": "SMS Sent"}

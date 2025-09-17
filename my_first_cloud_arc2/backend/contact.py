#the function triggered by API Gateway (and input from API is passed as "event" parameter)
#checks whether the limit is not over
#stores it in the database
import traceback
import boto3
import json
from datetime import datetime, timezone
import os

dynamodb_table_name = os.environ['TABLE_NAME']
allowed_origin = os.environ['ALLOWED_ORIGIN']
max_sub_per_day = int(os.environ['MAX_SUBMISSIONS_PER_DAY'])

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(dynamodb_table_name)



def lambda_handler(event, context):
    print("Event", event)  # Log the incoming event for debugging
    # CORS headers
    headers = {
        "Access-Control-Allow-Origin": allowed_origin,
        "Access-Control-Allow-Credentials": "true",
        "Access-Control-Allow-Headers": "Content-Type",
        "Access-Control-Allow-Methods": "POST,OPTIONS"
    }

    try:
        # Parse incoming JSON body (API Gateway format)
        body = json.loads(event["body"])
        name = body.get("name")
        email = body.get("email")
        message = body.get("message")
        print("Parsed body", name,email,message) # Log parsed body for debugging

        if not name or not email or not message:
            return {
                "statusCode": 400,
                "headers": headers,
                "body": json.dumps({"error": "Missing required fields"})
            }

        now = datetime.now(timezone.utc)
        today_str = now.date().isoformat()

        # Fetch the existing record (if any)
        response = table.get_item(Key={"email": email})
        item = response.get("Item", {})

        # Extract or initialize submissions dictionary
        submissions = item.get("submissions", {})
        today_count = submissions.get(today_str, 0)

        if today_count >= max_sub_per_day:
            return {
                "statusCode": 429,
                "headers": headers,
                "body": json.dumps({"error": "Daily submission limit reached"})
            }

        # Increment today's count
        submissions[today_str] = today_count + 1

        # Update the item in DynamoDB without deleting previous data
        table.update_item(
            Key={"email": email},
            UpdateExpression="""
                SET #nm = :name,
                    #msg = :message,
                    submissions = :subs,
                    #ts = :timestamp
            """,
            ExpressionAttributeNames={
                "#nm": "name",
                "#msg": "message",
                "#ts": "timestamp"
            },
            ExpressionAttributeValues={
                ":name": name,
                ":message": message,
                ":subs": submissions,
                ":timestamp": now.isoformat()
            }
        )

        return {
            "statusCode": 200,
            "headers": headers,
            "body": json.dumps({"message": "Submission successful!"})
        }

    except json.JSONDecodeError:
        return {
            "statusCode": 400,
            "headers": headers,
            "body": json.dumps({"error": "Invalid JSON format"})
        }
    except Exception as e:
        print("Error:", str(e))
        traceback.print_exc()
        return {
            "statusCode": 500,
            "headers": headers,
            "body": json.dumps({"error": "Internal server error"})
        }


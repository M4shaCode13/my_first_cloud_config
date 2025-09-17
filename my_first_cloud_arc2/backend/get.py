#retrieves the data from the database and sends it to the frontend

import json
from decimal import Decimal
import boto3
import os


dynamodb_table_name = os.environ['TABLE_NAME']
allowed_origin = os.environ['ALLOWED_ORIGIN']

dynamodb = boto3.resource('dynamodb')
table = dynamodb.Table(dynamodb_table_name)

class DecimalEncoder(json.JSONEncoder):
    def default(self, obj):
        if isinstance(obj, Decimal):
            return float(obj)
        return super(DecimalEncoder, self).default(obj)

def lambda_handler(event, context):
    try:
        headers = {
            "Access-Control-Allow-Origin": allowed_origin,
            "Access-Control-Allow-Credentials": "true",
            "Access-Control-Allow-Headers": "Content-Type",
            "Access-Control-Allow-Methods": "GET,OPTIONS"
        }
        
        params = event.get('queryStringParameters') or {}
        email = params.get('email')
        
        if email:
            response = table.get_item(Key={'email': email})
            if 'Item' in response:
                return {
                    "statusCode": 200,
                    "headers": headers,
                    "body": json.dumps(response['Item'], cls=DecimalEncoder)
                }
            else:
                return {
                    "statusCode": 404,
                    "headers": headers,
                    "body": json.dumps({'error': 'No messages found for this email'})
                }
        else:
            response = table.scan()
            items = response.get('Items', [])
            return {
                "statusCode": 200,
                "headers": headers,
                "body": json.dumps(items, cls=DecimalEncoder)
            }
            
    except Exception as e:
        print("Error:", str(e))
        return {
            "statusCode": 500,
            "headers": headers,
            "body": json.dumps({'error': 'Internal server error'})
        }
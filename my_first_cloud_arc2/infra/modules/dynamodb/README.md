The module uses the AWS database service, called DynamoDB to store/retrieve data. 

What exactly the code does?

1. Creates a DynamoDB table with primary key (partition).

2. Sets read/write capacity (or uses on-demand mode).

3. Outputs table name or ARN for use in Lambdas or other modules.

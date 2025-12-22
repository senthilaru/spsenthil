#!/bin/bash

BUCKET_NAME="spsenthil.com"
REGION="us-east-1" # Change if needed

echo "Deploying to s3://$BUCKET_NAME..."

# Create bucket if it doesn't exist
aws s3 mb s3://$BUCKET_NAME --region $REGION 2>/dev/null

# Enable connection
aws s3 website s3://$BUCKET_NAME --index-document index.html

# Sync files
aws s3 sync . s3://$BUCKET_NAME --exclude ".git/*" --exclude "deploy.sh" --delete

# Set policy (Mac/Linux compatible JSON inline)
POLICY='{
    "Version": "2012-10-17",
    "Statement": [{
        "Sid": "PublicReadGetObject",
        "Effect": "Allow",
        "Principal": "*",
        "Action": "s3:GetObject",
        "Resource": "arn:aws:s3:::'$BUCKET_NAME'/*"
    }]
}'

echo "Applying public read policy..."
# Write temp policy file to avoid quoting issues
echo $POLICY > policy.json
aws s3api put-bucket-policy --bucket $BUCKET_NAME --policy file://policy.json
rm policy.json

echo "Deployment complete!"
echo "Website URL: http://$BUCKET_NAME.s3-website-$REGION.amazonaws.com"

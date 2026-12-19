#!/bin/bash

BUCKET_NAME="spsenthil.com"

echo "Deploying content to s3://$BUCKET_NAME..."

# Sync files (S3 is private, so no ACL setting needed)
aws s3 sync . s3://$BUCKET_NAME --exclude ".git/*" --exclude "deploy.sh" --exclude "terraform/*" --delete

echo "Deployment complete!"
echo "Note: If you don't see changes immediately, you may need to create a CloudFront invalidation."

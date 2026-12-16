#!/usr/bin/env bash

# A copy of trade-gateway-local-environment/scripts/floci/ready.d/10-setup.sh. Keep the two in step.

# test-reports
awslocal s3 mb s3://reports

# trade-gateway-publisher
awslocal sns create-topic --name trade_gateway_publisher_ched_stream_internal.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'
awslocal sns create-topic --name trade_gateway_publisher_ched_updates.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'
awslocal sns create-topic --name trade_gateway_publisher_intra_stream_internal.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'
awslocal sns create-topic --name trade_gateway_publisher_intra_updates.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'

awslocal sqs create-queue --queue-name trade_gateway_publisher_ched_stream_internal_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'
awslocal sqs create-queue --queue-name trade_gateway_publisher_ched_stream_internal_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_ched_stream_internal_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_ched_stream_internal_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_ched_updates.fifo\"}}}]}"}'

awslocal sqs create-queue --queue-name trade_gateway_publisher_ched_stream_internal_asb_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'
awslocal sqs create-queue --queue-name trade_gateway_publisher_ched_stream_internal_asb_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_ched_stream_internal_asb_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_ched_stream_internal_asb_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_ched_stream_internal.fifo\"}}}]}" }'

awslocal sqs create-queue --queue-name trade_gateway_publisher_intra_stream_internal_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'
awslocal sqs create-queue --queue-name trade_gateway_publisher_intra_stream_internal_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_stream_internal_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_stream_internal_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_stream_internal.fifo\"}}}]}"}'

awslocal sqs create-queue --queue-name trade_gateway_publisher_intra_stream_internal_asb_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'
awslocal sqs create-queue --queue-name trade_gateway_publisher_intra_stream_internal_asb_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_stream_internal_asb_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_stream_internal_asb_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_updates.fifo\"}}}]}" }'

awslocal sqs create-queue --queue-name trade_gateway_publisher_intra_updates_test.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_updates_test.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_intra_updates.fifo\"}}}]}"}'

awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_ched_stream_internal.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_ched_stream_internal_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_ched_updates.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_ched_stream_internal_asb_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_intra_stream_internal.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_intra_stream_internal_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_intra_updates.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_intra_stream_internal_asb_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_intra_updates.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_intra_updates_test.fifo --attributes '{"RawMessageDelivery":"true"}'

# trade-gateway-publisher: DOCOMs go no further than SNS, so there is no ASB queue
awslocal sns create-topic --name trade_gateway_publisher_docom_stream_internal.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'
awslocal sns create-topic --name trade_gateway_publisher_docom_updates.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'

awslocal sqs create-queue --queue-name trade_gateway_publisher_docom_stream_internal_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'
awslocal sqs create-queue --queue-name trade_gateway_publisher_docom_stream_internal_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_docom_stream_internal_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_docom_stream_internal_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_docom_stream_internal.fifo\"}}}]}"}'

awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_docom_stream_internal.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_docom_stream_internal_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'


# NEW: ClassificationTreeNode resources

# SNS topic
awslocal sns create-topic --name trade_gateway_publisher_refdata_stream_internal.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'

# Publisher dead-letter queue
awslocal sqs create-queue --queue-name trade_gateway_publisher_refdata_stream_internal_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'

# Publisher queue
awslocal sqs create-queue --queue-name trade_gateway_publisher_refdata_stream_internal_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_refdata_stream_internal_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_refdata_stream_internal_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_refdata_stream_internal.fifo\"}}}]}"}'

# ASB publisher dead-letter queue
awslocal sqs create-queue --queue-name trade_gateway_publisher_refdata_stream_internal_asb_publisher-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'

# ASB publisher queue
awslocal sqs create-queue --queue-name trade_gateway_publisher_refdata_stream_internal_asb_publisher.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true","RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_refdata_stream_internal_asb_publisher-deadletter.fifo\",\"maxReceiveCount\":\"1\"}","Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_publisher_refdata_stream_internal_asb_publisher.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_publisher_refdata_stream_internal.fifo\"}}}]}"}'

# SNS -> Publisher SQS
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_refdata_stream_internal.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_refdata_stream_internal_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'

# SNS -> ASB Publisher SQS
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_publisher_refdata_stream_internal.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_publisher_refdata_stream_internal_asb_publisher.fifo --attributes '{"RawMessageDelivery":"true"}'



# CHED attachments resources

# S3 bucket
awslocal s3 mb s3://trade-gateway-documents

# SNS FIFO topic
awslocal sns create-topic --name trade_gateway_ched_attachments_internal.fifo --attributes '{"FifoTopic":"true","ContentBasedDeduplication":"true"}'

# SQS dead-letter queue
awslocal sqs create-queue --queue-name trade_gateway_ched_attachments_internal_downloader-deadletter.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'

# SQS downloader queue
awslocal sqs create-queue --queue-name trade_gateway_ched_attachments_internal_downloader.fifo --attributes '{"FifoQueue":"true","ContentBasedDeduplication":"true"}'

# Configure dead-letter queue and SNS permissions
awslocal sqs set-queue-attributes \
  --queue-url http://floci:4566/000000000000/trade_gateway_ched_attachments_internal_downloader.fifo --attributes '{
    "RedrivePolicy":"{\"deadLetterTargetArn\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_ched_attachments_internal_downloader-deadletter.fifo\",\"maxReceiveCount\":\"1\"}",
    "Policy":"{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"sns.amazonaws.com\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:'"$AWS_REGION"':000000000000:trade_gateway_ched_attachments_internal_downloader.fifo\",\"Condition\":{\"ArnEquals\":{\"aws:SourceArn\":\"arn:aws:sns:'"$AWS_REGION"':000000000000:trade_gateway_ched_attachments_internal.fifo\"}}}]}"
  }'

# SNS -> SQS subscription
awslocal sns subscribe --topic-arn arn:aws:sns:$AWS_REGION:000000000000:trade_gateway_ched_attachments_internal.fifo --protocol sqs --notification-endpoint arn:aws:sqs:$AWS_REGION:000000000000:trade_gateway_ched_attachments_internal_downloader.fifo --attributes '{"RawMessageDelivery":"true"}'
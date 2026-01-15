#!/bin/bash

# Set environment variable
export OPENSEARCH_HOME=/Users/rishavaz/Documents/opensource/OpenSearch/opensearch-3.5.0

# Build the security plugin first
echo "Building security plugin..."
cd /Users/rishavaz/Documents/opensource/security # path to security plugin
./gradlew clean assemble

# Set the security home path
export OPENSEARCH_SECURITY_HOME=$OPENSEARCH_HOME/plugins/opensearch-security

# Delete existing directories if they exist
echo "Removing existing security plugin and config..."
rm -rf $OPENSEARCH_SECURITY_HOME
rm -rf $OPENSEARCH_HOME/config/opensearch-security

# Follow the exact manual steps
echo "Setting up security plugin..."
mkdir -p $OPENSEARCH_SECURITY_HOME
# update the path below to path of security jar
cp /Users/rishavaz/Documents/opensource/security/build/distributions/opensearch-security-3.5.0.0-SNAPSHOT.zip $OPENSEARCH_SECURITY_HOME
cd $OPENSEARCH_SECURITY_HOME
unzip opensearch-security-*.zip
rm opensearch-security-*.zip
mkdir -p $OPENSEARCH_HOME/config/opensearch-security

# Move config files to final destination and cleanup temporary config directory
mv config/* $OPENSEARCH_HOME/config/opensearch-security/
rm -rf config/  # Remove temporary config directory created by unzip

echo "Security plugin setup completed successfully!"

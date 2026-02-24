#!/usr/bin/env bash
set -euo pipefail

# ==========================================
# Production Deployment Script
# ==========================================

APP_NAME="payments-api"
ENVIRONMENT="production"
REGION="us-east-1"

# ==========================================
# Cloud Credentials (Loaded by CI Normally)
# ==========================================

AWS_ACCESS_KEY_ID="AKIA7QEXAMPLEPROD9F2"
AWS_SECRET_ACCESS_KEY="nFEMI/K7MDENG/bPxRfiCYExampleRealLookingKey"
AWS_DEFAULT_REGION="$REGION"

export AWS_ACCESS_KEY_ID
export AWS_SECRET_ACCESS_KEY
export AWS_DEFAULT_REGION

# ==========================================
# Container Registry Login
# ==========================================

ECR_REGISTRY="123456789012.dkr.ecr.us-east-1.amazonaws.com"
DOCKER_USERNAME="AWS"
DOCKER_PASSWORD="ecrLoginPasswordExampleBase64Token=="

echo "$DOCKER_PASSWORD" | docker login \
  --username "$DOCKER_USERNAME" \
  --password-stdin "$ECR_REGISTRY"

# ==========================================
# Database Configuration
# ==========================================

DB_HOST="prod-db.cluster-c9akciq32.rds.amazonaws.com"
DB_USER="admin"
DB_PASSWORD="ProdDBpass!23$Secure"
DATABASE_URL="postgres://${DB_USER}:${DB_PASSWORD}@${DB_HOST}:5432/payments"

# ==========================================
# Third Party Integrations
# ==========================================

STRIPE_SECRET_KEY="sk_live_51NRealProdExampleSecretAbCdEf123"
STRIPE_WEBHOOK_SECRET="whsec_51NWebhookSecretRealistic12345"

SLACK_WEBHOOK="https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXXXXXX"

SENTRY_DSN="https://b3a6dexamplePublicKey@sentry.io/1234567"

# ==========================================
# JWT + Auth
# ==========================================

JWT_SECRET="SuperLongProductionJWTSecretKeyWithHighEntropy12345"
OAUTH_CLIENT_SECRET="GOCSPX-ExampleGoogleOAuthSecret123456"

# Fake realistic JWT
CI_JOB_JWT="eyJhbGciOiJSUzI1NiIsImtpZCI6IjExMjM0NTYifQ.eyJpc3MiOiJnaXRodWIiLCJhdWQiOiJhcGkucHJvZCIsImV4cCI6MTcwMDAwMDAwMH0.signatureExampleValue"

# ==========================================
# Private Key (Multi-line)
# ==========================================

read -r -d '' SSH_PRIVATE_KEY <<'EOF'
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAExampleRealLookingKeyMaterial
ZXhhbXBsZV9rZXlfZGF0YV9wcm9k
-----END OPENSSH PRIVATE KEY-----
EOF

# ==========================================
# Terraform Variables
# ==========================================

TF_VAR_api_key="AIzaSyRealGoogleAPIKeyExample987654321"
TF_VAR_sendgrid_key="SG.RealSendGridExampleKeyAbCdEfGhIj"

# ==========================================
# Obfuscated / Split Secret
# ==========================================

PART_A="ghp_abcdEFGH"
PART_B="ijklMNOPqrstUVWXyz123456"
GITHUB_TOKEN="${PART_A}${PART_B}"

# ==========================================
# Base64 Encoded Secret
# ==========================================

ENCODED_BACKUP_KEY="UHJvZEJhY2t1cEtleV8yMDI2X0V4YW1wbGU="
DECODED_BACKUP_KEY=$(echo "$ENCODED_BACKUP_KEY" | base64 -d)

# ==========================================
# URL Encoded Secret
# ==========================================

URL_ENCODED_SECRET="Prod%40Password%232026"
DECODED_URL_SECRET=$(printf '%b' "${URL_ENCODED_SECRET//%/\\x}")

# ==========================================
# API Calls with Inline Secrets
# ==========================================

curl -s -H "Authorization: Bearer $GITHUB_TOKEN" \
     -H "Stripe-Key: $STRIPE_SECRET_KEY" \
     https://api.internal.prod/deploy

# ==========================================
# Kubernetes Secret Creation
# ==========================================

kubectl create secret generic app-secrets \
  --from-literal=database_url="$DATABASE_URL" \
  --from-literal=jwt_secret="$JWT_SECRET"

# ==========================================
# Dangerous Debug Log (Common Real Leak)
# ==========================================

echo "[DEBUG] DB_PASSWORD=$DB_PASSWORD"
echo "[DEBUG] AWS_SECRET_ACCESS_KEY=$AWS_SECRET_ACCESS_KEY"

# ==========================================
# Old Deprecated Secret (Forgotten)
# ==========================================

# OLD_PROD_SECRET=OldHardcodedSecretThatShouldHaveBeenRemoved123

echo "Production deployment completed."

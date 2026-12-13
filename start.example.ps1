

# LIORAVELI AI - AI & Automation Studio
# Local n8n startup script

# Data storage
$env:N8N_USER_FOLDER = "$HOME\LIORAVELI-n8n-data"

# Database configuration
$env:DB_TYPE = "sqlite"

# Network configuration
$env:N8N_PORT = "5680"
$env:N8N_RUNNERS_BROKER_PORT = "5681"
$env:N8N_LISTEN_ADDRESS = "127.0.0.1"

# Webhook configuration
$env:N8N_WEBHOOK_URL = "https://YOUR-NGROK-DOMAIN.ngrok-free.dev/"
$env:N8N_PROXY_HOPS = "1"

# Start n8n
n8n start



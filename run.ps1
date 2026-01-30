Write-Host "Starting Book App Database..."

# --- STOP AND REMOVE EXISTING CONTAINERS + VOLUMES ---
docker compose down -v

# --- START DATABASE ---
docker compose up -d

Write-Host "Waiting for PostgreSQL to initialize..."
Start-Sleep -Seconds 5

Write-Host "Database is up and schema loaded!"
Write-Host "DB: bookapp_db"
Write-Host "User: bookapp"
Write-Host "Password: bookapp_password"
Write-Host "Port: 5432"

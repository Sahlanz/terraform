param([string]$pesan = "update terraform")

terraform fmt
terraform init -backend=false
terraform validate
if ($LASTEXITCODE -ne 0) { Write-Host "Validate gagal, perbaiki dulu."; exit 1 }

git add .
git commit -m $pesan
git pull
git push
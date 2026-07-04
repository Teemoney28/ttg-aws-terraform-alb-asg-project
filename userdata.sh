#!/bin/bash

sudo apt update -y
sudo apt install nginx -y

sudo systemctl enable nginx
sudo systemctl start nginx

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
<title>TTG Contracting Solution LLC</title>
</head>

<body style="text-align:center;font-family:Arial;background:#f5f5f5;">

<h1>Welcome to TTG Contracting Solution LLC</h1>

<h2>Terraform Deployment Successful!</h2>

<p>Your AWS infrastructure was deployed successfully using Terraform.</p>

</body>
</html>
EOF
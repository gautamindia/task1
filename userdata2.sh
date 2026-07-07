#!/bin/bash

apt update -y
apt install apache2 -y

systemctl enable apache2
systemctl start apache2

cat <<EOF > /var/www/html/index.html

<!DOCTYPE html>
<html>
<head>
<title>  Web Server 2</title>
</head>

<body style="background:#e8f8ff;text-align:center;font-family:Arial">

<h1>Welcome to Web Server 2</h1>

<h2> BM Infotrade </h2>

<p>This webpage is hosted on Linux Server 2</p>

</body>
</html>

EOF
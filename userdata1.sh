#!/bin/bash

apt update -y
apt install apache2 -y

systemctl enable apache2
systemctl start apache2

cat <<EOF > /var/www/html/index.html

<!DOCTYPE html>
<html>
<head>
<title>  Web Server 1</title>
</head>

<body style="background:#f4f4f4;text-align:center;font-family:Arial">

<h1>Welcome to Web Server 1</h1>

<h2> BM Infotrade </h2>

<p>This webpage is hosted on Linux Server 1</p>

</body>
</html>

EOF
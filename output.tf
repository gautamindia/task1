output "WebServer1_Public_IP" {
  value = aws_instance.web1.public_ip
}

output "WebServer2_Public_IP" {
  value = aws_instance.web2.public_ip
}
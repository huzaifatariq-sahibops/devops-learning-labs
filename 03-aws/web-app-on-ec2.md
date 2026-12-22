# Launch a Linux server on EC2 and serve a web page

1. Launched an Ubuntu t2.micro in the default VPC with a new key pair (`chmod 600 key.pem`).
2. Security group: SSH 22 from my IP only, HTTP 80 from anywhere.
3. Connected: `ssh -i key.pem ubuntu@<public-ip>`.
4. Installed and started a web server:

```bash
sudo apt update && sudo apt install -y nginx
sudo systemctl enable --now nginx
echo '<h1>Deployed on EC2</h1>' | sudo tee /var/www/html/index.html
curl -I localhost
```

5. Opened `http://<public-ip>` in the browser. Stopped the instance afterwards to avoid charges.

If the page does not open: check the security group (port 80), `systemctl status nginx`, and `sudo ss -tlnp | grep :80`.

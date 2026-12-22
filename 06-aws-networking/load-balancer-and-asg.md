# Application Load Balancer and Auto Scaling Group

1. **Target group** (HTTP 5000, health check path `/health`).
2. **ALB** in the two public subnets; its security group allows 80 from anywhere. The app servers' security group allows 5000 **only from the ALB's security group**.
3. **Launch template**: Amazon Linux, the app security group, no public IP, and user data that installs and starts the app:

```bash
#!/bin/bash
dnf install -y python3-pip
pip3 install flask gunicorn
mkdir -p /opt/app && cat > /opt/app/app.py <<'APP'
from flask import Flask
import socket
app = Flask(__name__)
@app.get("/")
def index(): return f"Served by {socket.gethostname()}\n"
@app.get("/health")
def health(): return "ok\n"
APP
cd /opt/app && nohup gunicorn --bind 0.0.0.0:5000 app:app &
```

4. **Auto Scaling Group** in the two private subnets, attached to the target group, desired 2 / min 2 / max 4, target tracking on 50% average CPU.
5. Tested: refreshing the ALB address alternates between hostnames; terminating one instance makes the ASG start a replacement that turns healthy in the target group.

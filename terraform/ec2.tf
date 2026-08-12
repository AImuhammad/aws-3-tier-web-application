data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "app_az1" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.private_app_az1.id
  vpc_security_group_ids = [aws_security_group.app.id]

  iam_instance_profile = aws_iam_instance_profile.ec2.name

  associate_public_ip_address = false

  user_data = <<-EOF
              #!/bin/bash

              dnf update -y
              dnf install -y nginx python3-pip

              pip3 install flask boto3 pymysql

              mkdir -p /opt/three-tier-app

              cat > /opt/three-tier-app/app.py <<'PYTHON'
              from flask import Flask
              import boto3
              import pymysql
              import json

              app = Flask(__name__)

              REGION = "us-east-1"
              DB_HOST = "${aws_db_instance.main.address}"
              DB_PORT = 3306
              DB_NAME = "appdb"
              SECRET_ARN = "${aws_db_instance.main.master_user_secret[0].secret_arn}"

              def get_secret():
                  client = boto3.client("secretsmanager", region_name=REGION)
                  response = client.get_secret_value(SecretId=SECRET_ARN)
                  return json.loads(response["SecretString"])

              @app.route("/")
              def home():
                  try:
                      secret = get_secret()

                      connection = pymysql.connect(
                          host=DB_HOST,
                          port=DB_PORT,
                          user=secret["username"],
                          password=secret["password"],
                          database=DB_NAME,
                          connect_timeout=5
                      )

                      connection.close()

                      return """
                      <h1>AWS 3-Tier Application</h1>
                      <p>Application Server: AZ1</p>
                      <p>RDS Connection: SUCCESS</p>
                      <p>Secrets Manager: SUCCESS</p>
                      """

                  except Exception as e:
                      return f"""
                      <h1>AWS 3-Tier Application</h1>
                      <p>RDS Connection: FAILED</p>
                      <p>Secrets Manager: FAILED</p>
                      <p>Error: {e}</p>
                      """

              app.run(host="127.0.0.1", port=5000)
              PYTHON

              cat > /etc/systemd/system/three-tier-app.service <<'SERVICE'
              [Unit]
              Description=AWS 3-Tier Flask Application
              After=network.target

              [Service]
              Type=simple
              ExecStart=/usr/bin/python3 /opt/three-tier-app/app.py
              Restart=always
              RestartSec=5

              [Install]
              WantedBy=multi-user.target
              SERVICE

              systemctl daemon-reload
              systemctl enable three-tier-app
              systemctl start three-tier-app

              systemctl enable nginx
              systemctl start nginx

              cat > /etc/nginx/conf.d/three-tier-app.conf <<'NGINX'
              server {
                  listen 80;
                  listen [::]:80;

                  server_name _;

                  location / {
                      proxy_pass http://127.0.0.1:5000;
                      proxy_set_header Host $host;
                      proxy_set_header X-Real-IP $remote_addr;
                      proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                      proxy_set_header X-Forwarded-Proto $scheme;
                  }
              }
              NGINX

              rm -f /etc/nginx/conf.d/default.conf

              nginx -t
              systemctl restart nginx
              EOF

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-app-az1"
      Tier = "Private-App"
    }
  )
}

resource "aws_instance" "app_az2" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.private_app_az2.id
  vpc_security_group_ids = [aws_security_group.app.id]

  iam_instance_profile = aws_iam_instance_profile.ec2.name

  associate_public_ip_address = false

  user_data = <<-EOF
              #!/bin/bash

              dnf update -y
              dnf install -y nginx python3-pip

              pip3 install flask boto3 pymysql

              mkdir -p /opt/three-tier-app

              cat > /opt/three-tier-app/app.py <<'PYTHON'
              from flask import Flask
              import boto3
              import pymysql
              import json

              app = Flask(__name__)

              REGION = "us-east-1"
              DB_HOST = "${aws_db_instance.main.address}"
              DB_PORT = 3306
              DB_NAME = "appdb"
              SECRET_ARN = "${aws_db_instance.main.master_user_secret[0].secret_arn}"

              def get_secret():
                  client = boto3.client("secretsmanager", region_name=REGION)
                  response = client.get_secret_value(SecretId=SECRET_ARN)
                  return json.loads(response["SecretString"])

              @app.route("/")
              def home():
                  try:
                      secret = get_secret()

                      connection = pymysql.connect(
                          host=DB_HOST,
                          port=DB_PORT,
                          user=secret["username"],
                          password=secret["password"],
                          database=DB_NAME,
                          connect_timeout=5
                      )

                      connection.close()

                      return """
                      <h1>AWS 3-Tier Application</h1>
                      <p>Application Server: AZ2</p>
                      <p>RDS Connection: SUCCESS</p>
                      <p>Secrets Manager: SUCCESS</p>
                      """

                  except Exception as e:
                      return f"""
                      <h1>AWS 3-Tier Application</h1>
                      <p>RDS Connection: FAILED</p>
                      <p>Secrets Manager: FAILED</p>
                      <p>Error: {e}</p>
                      """

              app.run(host="127.0.0.1", port=5000)
              PYTHON

              cat > /etc/systemd/system/three-tier-app.service <<'SERVICE'
              [Unit]
              Description=AWS 3-Tier Flask Application
              After=network.target

              [Service]
              Type=simple
              ExecStart=/usr/bin/python3 /opt/three-tier-app/app.py
              Restart=always
              RestartSec=5

              [Install]
              WantedBy=multi-user.target
              SERVICE

              systemctl daemon-reload
              systemctl enable three-tier-app
              systemctl start three-tier-app

              systemctl enable nginx
              systemctl start nginx

              cat > /etc/nginx/conf.d/three-tier-app.conf <<'NGINX'
              server {
                  listen 80;
                  listen [::]:80;

                  server_name _;

                  location / {
                      proxy_pass http://127.0.0.1:5000;
                      proxy_set_header Host $host;
                      proxy_set_header X-Real-IP $remote_addr;
                      proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                      proxy_set_header X-Forwarded-Proto $scheme;
                  }
              }
              NGINX

              rm -f /etc/nginx/conf.d/default.conf

              nginx -t
              systemctl restart nginx
              EOF

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-app-az2"
      Tier = "Private-App"
    }
  )
}

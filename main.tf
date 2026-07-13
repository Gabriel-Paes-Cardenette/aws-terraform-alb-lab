resource "aws_vpc" "alb_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "terraform-alb-vpc"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}
resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.alb_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "terraform-alb-public-subnet-1"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = aws_vpc.alb_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name        = "terraform-alb-public-subnet-2"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}
resource "aws_internet_gateway" "alb_igw" {
  vpc_id = aws_vpc.alb_vpc.id

  tags = {
    Name        = "terraform-alb-igw"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}
resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.alb_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.alb_igw.id
  }

  tags = {
    Name        = "terraform-alb-public-route-table"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_route_table_association" "public_subnet_1_association" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_route_table.id
}

resource "aws_route_table_association" "public_subnet_2_association" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_route_table.id
}
resource "aws_security_group" "alb_sg" {
  name        = "terraform-alb-sg"
  description = "Security Group for Application Load Balancer"
  vpc_id      = aws_vpc.alb_vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "terraform-alb-sg"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_security_group" "ec2_sg" {
  name        = "terraform-ec2-sg"
  description = "Security Group for EC2 Instances"
  vpc_id      = aws_vpc.alb_vpc.id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "terraform-ec2-sg"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["137112412989"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "web_server_1" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_subnet_1.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl enable httpd
              systemctl start httpd
              echo "<h1>Web Server 1</h1><p>Provisioned with Terraform</p>" > /var/www/html/index.html
              EOF

  tags = {
    Name        = "terraform-alb-web-server-1"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_instance" "web_server_2" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_subnet_2.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl enable httpd
              systemctl start httpd
              echo "<h1>Web Server 2</h1><p>Provisioned with Terraform</p>" > /var/www/html/index.html
              EOF

  tags = {
    Name        = "terraform-alb-web-server-2"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}
resource "aws_lb_target_group" "web_tg" {
  name     = "terraform-alb-web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.alb_vpc.id

  health_check {
    enabled             = true
    path                = "/"
    protocol            = "HTTP"
    port                = "traffic-port"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    matcher             = "200"
  }

  tags = {
    Name        = "terraform-alb-web-tg"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_lb_target_group_attachment" "web_server_1" {
  target_group_arn = aws_lb_target_group.web_tg.arn
  target_id        = aws_instance.web_server_1.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "web_server_2" {
  target_group_arn = aws_lb_target_group.web_tg.arn
  target_id        = aws_instance.web_server_2.id
  port             = 80
}
resource "aws_lb" "web_alb" {
  name               = "terraform-web-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb_sg.id
  ]

  subnets = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]

  enable_deletion_protection = false

  tags = {
    Name        = "terraform-web-alb"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.web_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web_tg.arn
  }
}
output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.web_alb.dns_name
}

output "alb_url" {
  description = "URL used to access the application"
  value       = "http://${aws_lb.web_alb.dns_name}"
}

output "web_server_1_id" {
  description = "Instance ID of Web Server 1"
  value       = aws_instance.web_server_1.id
}

output "web_server_2_id" {
  description = "Instance ID of Web Server 2"
  value       = aws_instance.web_server_2.id
}

output "target_group_arn" {
  description = "ARN of the Application Load Balancer target group"
  value       = aws_lb_target_group.web_tg.arn
}
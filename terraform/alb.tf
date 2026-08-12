resource "aws_lb_target_group" "app" {
  name     = "aws-3tier-dev-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    enabled             = true
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-target-group"
      Tier = "Public"
    }
  )
}

resource "aws_lb_target_group_attachment" "app_az1" {
  target_group_arn = aws_lb_target_group.app.arn
  target_id        = aws_instance.app_az1.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "app_az2" {
  target_group_arn = aws_lb_target_group.app.arn
  target_id        = aws_instance.app_az2.id
  port             = 80
}

resource "aws_lb" "app" {
  name               = "aws-3tier-dev-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb.id
  ]

  subnets = [
    aws_subnet.public_az1.id,
    aws_subnet.public_az2.id
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-alb"
      Tier = "Public"
    }
  )
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}

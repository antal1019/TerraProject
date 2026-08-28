resource "aws_lb" "elb-project" {
  name               = "elb-project"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.elb-sg.id]
  subnets            = [aws_subnet.subnet-pub-1.id, aws_subnet.subnet-pub-2.id]

  enable_deletion_protection = false

  tags = {
    Environment = "production"
    Name        = "elb-project"
  }
}

resource "aws_lb_target_group" "project-tg" {
  name     = "target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.vpc-project.id
}

resource "aws_lb_target_group_attachment" "tg-attachment1" {
  target_group_arn = aws_lb_target_group.project-tg.arn
  target_id        = aws_instance.web01.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "tg-attachment2" {
  target_group_arn = aws_lb_target_group.project-tg.arn
  target_id        = aws_instance.web02.id
  port             = 80
}

resource "aws_lb_listener" "lb-listener" {
  load_balancer_arn = aws_lb.elb-project.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.project-tg.arn
  }
}

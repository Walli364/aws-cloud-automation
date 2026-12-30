resource "aws_alb" "app-alb" {
    name = "app-alb"
    internal = false
    load_balancer_type = "application"
    security_groups = [aws_security_group.alb-sg.id]
    subnets = [for subnet in aws_subnet.public-subnet : subnet.id]
}

resource "aws_alb_listener" "app-listener" {
    load_balancer_arn = aws_alb.app-alb.arn
    port = 80
    protocol = "HTTP"
    default_action {
        type = "forward"
        target_group_arn = aws_lb_target_group.app-tg.arn
    }
}
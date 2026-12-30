resource "aws_autoscaling_group" "app-asg" {
    name = "app-asg"
    min_size = 1
    max_size = 2
    vpc_zone_identifier = [for subnet in aws_subnet.private-subnet : subnet.id]
    target_group_arns = [aws_lb_target_group.app-tg.arn]
    health_check_type = "ELB"
    health_check_grace_period = 120
    launch_template {
        id = aws_launch_template.my-lt.id
        version = "$Latest"
    }
    tag {
        key                 = "Name"
        value               = "self-healing-app-node"
        propagate_at_launch = true
    }
}
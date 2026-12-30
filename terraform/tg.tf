resource "aws_lb_target_group" "app-tg" {
    vpc_id = aws_vpc.my-vpc.id
    name = "app-tg"
    port = 80
    protocol = "HTTP"
    health_check {
        path = "/"
        matcher = "200"
    }
}
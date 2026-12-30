resource "aws_security_group" "alb-sg" {
    vpc_id = aws_vpc.my-vpc.id

#For incoming traffic from the internet to the ALB, we allow HTTP (port 80) here.
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

#For outgoing traffic from the ALB to the internet, we allow all outbound traffic here.
resource "aws_security_group" "app-sg" {
    vpc_id = aws_vpc.my-vpc.id
    

#inbound rule
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        security_groups = [aws_security_group.alb-sg.id]
    }

#outbound rule
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
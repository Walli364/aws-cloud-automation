data "aws_ami" "my-ami" {
    most_recent = true
    owners      = ["099720109477"]

    filter {
        name   = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
    }

    filter {
        name   = "architecture"
        values = ["x86_64"]
    }

    filter {
        name   = "root-device-type"
        values = ["ebs"]
    }
}

resource "aws_launch_template" "my-lt" {
    name = "my-lt"
    image_id = data.aws_ami.my-ami.id
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.app-sg.id]
    
    tag_specifications {
        resource_type = "instance"

        tags = {
            Name = "self-healing-app-node"
            Role = "app"
        }
    }

    iam_instance_profile {
        name = aws_iam_instance_profile.ec2-ssm-instance-profile.name
    }
}
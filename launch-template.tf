####################################################
# Launch Template
####################################################

resource "aws_launch_template" "ttg_launch_template" {

  name_prefix = "ttg-launch-template-"

  image_id = data.aws_ami.ubuntu.id

  instance_type = var.instance_type

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = base64encode(file("${path.module}/userdata.sh"))

  tag_specifications {

    resource_type = "instance"

    tags = {
      Name = "TTG-Web-Server"
    }

  }

}
resource "aws_instance" "terraform_Bharathi" {
    ami = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.allow_all_sg_test.id]
    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-tfvars-multi-envs"

      }
      )
}

resource "aws_security_group" "allow_all_sg_test" {
  name   =  "${local.common_name}-tfvars-multi-envs"

  egress {
    from_port        = var.egress_from_port # from port 0 to to port 0 means all ports
    to_port          = var.egress_to_port
    protocol         = var.protocol # -1 means all protocols
    cidr_blocks      = var.cidr # internet
  }

  ingress {
    from_port        = var.ingress_from_port # from port 0 to to port 0 means all ports
    to_port          = var.ingress_to_port
    protocol         = var.protocol # -1 means all protocols
    cidr_blocks      = var.cidr # internet
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-tfvars-multi-env"
    }
  )

}

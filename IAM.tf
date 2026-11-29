/*resource "aws_iam_user" "users" {
  name  = var.user[count.index]
  count = length(var.user) > 8 ? length(var.user) : 0
 */
/*tags = {
    #Name = "maya-${count.index}"
  }

   */
#}

/*resource "aws_instance" "teflon" {
  instance_type = "t3.micro"
  ami           = "ami-096ef200a877f36af"
  #vpc_security_group_ids = [aws_security_group.teflon.id]
  #subnet_id              = aws_subnet.teflon.id
  key_name  = "recovery1"
  count     = length(var.user)
  user_data = file("web.sh")

  tags = {
    Name = var.user[count.index]
  }
}

 */

/*resource "aws_iam_access_key" "lb" {
  user = aws_iam_user.lb.name
}

data "aws_iam_policy_document" "lb_ro" {
  statement {
    effect    = "Allow"
    actions   = ["ec2:Describe*"]
    resources = ["*"]
  }
}

resource "aws_iam_user_policy" "lb_ro" {
  name   = "test"
  user   = aws_iam_user.lb.name
  policy = data.aws_iam_policy_document.lb_ro.json
}

 */

resource "aws_iam_user" "users" {
  name     = each.value
  for_each = toset(var.user)
}
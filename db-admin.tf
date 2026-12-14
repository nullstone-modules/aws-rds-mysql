module "db_admin" {
  source  = "api.nullstone.io/nullstone/aws-mysql-db-admin/aws"
  version = "~> 0.3.6"

  name     = local.resource_name
  tags     = local.tags
  host     = aws_db_instance.this.address
  username = aws_db_instance.this.username
  password = random_password.this.result

  network = {
    vpc_id                  = local.vpc_id
    mysql_security_group_id = aws_security_group.this.id
    security_group_ids      = [aws_security_group.user.id]
    subnet_ids              = local.private_subnet_ids
  }
}

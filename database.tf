resource "aws_db_subnet_group" "vaultpay" {

    name  = "vaultpay-db-subnet-group"
    description = "Subnets for Vaultpay RDS DB "
    subnet_ids = module.vpc.db_private_subnet_ids

    tags = {
        Name = "vaultpay-db-subnet-group"
        Project = "var.project_name"
    }
  
}

resource "aws_security_group" "rds" {
  name        = "vaultpay-rds-sg"
  description = "SG for the Vaultpay RDS Instance"
  vpc_id      = module.vpc.vpc_id


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "vaultpay-rds-sg"
    Project = "var.project_name"
  }
}

resource "aws_db_instance" "vaultpay" {
  # General Settings
  allocated_storage           = 20
  db_name                     = var.db_name
  engine                      = "postgres"
  engine_version              = "18"
  instance_class              = "db.t4g.micro"
  identifier                  = "vaultpay-db"

 #Credentials
  manage_master_user_password = true
  username                    = "foo"

# Storage
 storage_type                = "gp3"
 storage_encrypted           = true

 # NEtwork & Access
 publicly_accessible        = false
 db_subnet_group_name       = aws_db_subnet_group.vaultpay.name
 vpc_security_group_ids     =  [aws_security_group.rds.id]

# Environment settings 
multi_az                   = var.multi_az
backup_retention_period    = var.backup_retention_period
deletion_protection       = var.deletion_protection
skip_final_snapshot       = var.skip_final_snapshot

tags = {

    Name = "vaultpay-db-instance"
    Project  = var.project_name
}

}



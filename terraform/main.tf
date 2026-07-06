module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "security" {
  source = "./modules/security"

  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
  my_ip_cidr   = var.my_ip_cidr
}

module "compute" {
  source = "./modules/compute"

  project_name        = var.project_name
  instance_count      = var.instance_count
  instance_type       = var.instance_type
  ssh_public_key_path = var.ssh_public_key_path
  public_subnet_ids   = module.networking.public_subnet_ids
  web_sg_id           = module.security.web_sg_id
}

module "database" {
  source = "./modules/database"

  project_name         = var.project_name
  private_subnet_ids   = module.networking.private_subnet_ids
  db_sg_id             = module.security.db_sg_id
  db_engine            = var.db_engine
  db_instance_class    = var.db_instance_class
  db_allocated_storage = var.db_allocated_storage
  db_name              = var.db_name
  db_username          = var.db_username
  db_password          = var.db_password
}

module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
}

module "monitoring" {
  source = "./modules/monitoring"

  project_name         = var.project_name
  instance_ids         = module.compute.instance_ids
  alarm_email          = var.alarm_email
  cpu_alarm_threshold  = var.cpu_alarm_threshold
  disk_alarm_threshold = var.disk_alarm_threshold
}

# Auto-generates the Ansible inventory from the EC2 instances Terraform just
# created, so `ansible-playbook` always targets whatever is currently live.
resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory/hosts.ini"
  content  = <<-EOT
    [app_servers]
    %{for ip in module.compute.public_ips~}
    ${ip}
    %{endfor~}

    [app_servers:vars]
    ansible_user=ec2-user
    ansible_ssh_private_key_file=~/.ssh/infra-automation
    ansible_ssh_common_args='-o StrictHostKeyChecking=no'
  EOT
}

variable "common_tags" {
    type = map
    default = {
        Terraform = "True"
        Environment = "Dev"
        Project = "expense"
    }
}

variable "project_name" {
    default = "expense"
  
}
variable "environment" {
    default = "dev"
  
}

variable "public_subnet_cidrs" {
    default = ["10.0.1.0/24", "10.0.5.0/24"]
  
}

variable "private_subnet_cidrs" {
    default = ["10.0.11.0/24", "10.0.15.0/24"]
  
}

variable "database_subnet_cidrs" {
    default = ["10.0.21.0/24", "10.0.25.0/24"]
  
}

variable "is_peering_required" {
    default = true
}

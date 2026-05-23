variable "project_name" {
    default = "expense"
  
}

variable "environment" {
    default = "dev"
  
}

variable "common_tags" {
    default = {
        Terraform = "true"
        Environment = "dev"
        Project = "expense"
    }
  
}

variable "domain_name" {
    type = string
    default = "nsrikanth.online"
  
}




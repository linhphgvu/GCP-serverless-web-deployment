variable "project_id"            { type = string }
variable "region"                { type = string }
variable "name_prefix"           { type = string }
variable "vpc_self_link"         { type = string }

variable "db_name"               { 
    type = string 
    default = "tutorials" 
    }
variable "db_user"               { 
    type = string 
    default = "tutorials_user" 
    }
variable "db_tier"               {
    type = string 
    default = "db-f1-micro" 
    }
variable "backup_retention_days" { 
    type = number 
    default = 7 
    }
variable "deletion_protection"   { 
    type = bool   
    default = false 
    }
variable "enable_debug_logging"  {
    type = bool   
    default = true 
    }

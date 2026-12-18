variable "region" { type = string }

variable "service_name"  { type = string }

variable "image"   { type = string }

variable "service_account_email" { type = string }

variable "vpc_connector_name" { type = string }

variable "environment"{ 
    type = string 
    default = "stg" 
}

variable "enable_debug_logging"  { 
    type = bool   
    default = true 
}

variable "max_scale" { 
    type = number 
    default = 5 
}

variable "public_invoker" { 
    type = bool   
    default = true 
}

variable "db_host"  { type = string }

variable "db_port"  { 
    type = number 
    default = 5432 
}

variable "db_name" { type = string }

variable "db_user" { type = string }

variable "db_password" { type = string }

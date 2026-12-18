variable "project_id"  { 
    type = string 
    }
variable "region" { 
    type = string 
    }  
variable "service_name"{ 
    type = string 
    }   
variable "domains" {
    type = list(string)
}
variable "dns_zone" { 
    type = string 
    }
variable "name_prefix"  { type = string }
variable "region"       { type = string }
variable "network_name" { type = string } 
variable "cidr" {
     type = string  
     default = "10.8.0.0/28" 
}

variable "project_id" { type = string }
variable "dockerhub_user" { type = string }
variable "ssh_source_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
variable "region" { default = "asia-south1" }
variable "zone" { default = "asia-south1-a" }
variable "ami_id" {
  type = string
  description = "This is the AMI Id used to create EC2 instance"
}
variable "instance_type" {
  type = string
  description = "Type of the instance used to create EC2 instance"
  validation {
    condition = contains(["t3.micro"], var.instance_type)
    error_message = "Please select other instance type"
  }
}
variable "sg_ids" {
  type = list
}
variable "tags" {
  type = map
  default = {} #optional
}
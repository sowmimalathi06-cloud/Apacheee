variable "centos_ami_id" {
  description = "CentOS 7 AMI for ap-south-1 region"
  type        = string
  default     = "ami-0e306788ff2473ccb"  # ✅ CentOS 7 (ap-south-1)
}

variable "instance_type" {
  description = "Instance type for EC2"
  type        = string
  default     = "t3.micro"
}

variable "key_pair" {
  description = "Your existing AWS key pair name"
  type        = string
  default     = "pratice"   # change if needed
}

variable "public_subnet" {
  description = "Subnet ID of the public subnet"
  type        = string
  default     = "subnet-06f6ada2f0c62ac9a"
}

variable "security_group" {
  description = "Security group ID(s)"
  type        = list(string)
  default     = ["sg-092944a0af35ffe27"]
}

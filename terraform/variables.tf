variable "resource_group_name" {
  type        = string
  description = "Tên của Resource Group"
  default     = "doancloudgroup-tf" # Thêm đuôi -tf để phân biệt với cái bạn làm bằng tay
}

variable "location" {
  type        = string
  description = "Khu vực đặt server"
  default     = "southeastasia" # Khu vực Đông Nam Á cho độ trễ thấp
}

variable "acr_name" {
  type        = string
  description = "Tên của Azure Container Registry (Phải là duy nhất, viết liền không dấu)"
  default     = "acrdoanmicroservices2026" # Bạn có thể đổi tên này cho đỡ đụng hàng
}

variable "aca_env_name" {
  type        = string
  description = "Tên của Container Apps Environment"
  default     = "env-microservices-doan"
}
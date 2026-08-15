variable "client_storage_s3_port" {
  type = number
  default = 9100
}

variable "client_storage_s3_admin_port" {
  type = number
  default = 9101
}

variable "client_app_port" {
  type = number
  default = 8180
}

variable "client_db_port" {
  type = number
  default = 3306
}

variable "fin_tech_service_port" {
  type = number
  default = 8181
}

variable "fin_tech_db_port" {
  type = number
  default = 3307
}

variable "data_mart_app_port" {
  type = number
  default = 8182
}


variable "data_mart_storage_s3_port" {
  type = number
  default = 9200
}

variable "data_mart_storage_s3_admin_port" {
  type = number
  default = 9201
}

variable "ai_analyser_status_port" {
  type = number
  default = 8280
}

variable data_transformer_admin_port {
  type = number
  default = 8281
}

variable dwh_port {
  type = number
  default = 3406
}
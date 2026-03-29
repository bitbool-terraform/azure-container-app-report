variable "container_apps" {
  description = "Container apps map"
  type        = any
}

variable "systemenv" {
  description = "Environment label to print in the document, e.g. dev/staging/prod"
  type        = string
}

variable "output_file_path" {
  description = "Where to write the markdown file"
  type        = string
}
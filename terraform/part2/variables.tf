variable "prefix" {
  description = "A prefix to be used for naming resources"
  type        = string
  default     = "myapp"
  sensitive   = false

  validation {
    condition     = length(var.prefix) >= 5
    error_message = "Value should be longer or equal to 5 characters."
  }
}

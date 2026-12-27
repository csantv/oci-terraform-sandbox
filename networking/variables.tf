variable "on_premise_hosts" {
  type = map(object({
    public_ip = string
    routes    = list(string)
  }))
  nullable = false
}

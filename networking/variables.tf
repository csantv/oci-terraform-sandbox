variable "on_premise_hosts" {
  type = map(object({
    public_ip  = string
    private_ip = string
  }))
  nullable = false
}

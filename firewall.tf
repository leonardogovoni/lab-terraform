resource "hcloud_firewall" "firewall" {
  name = "firewall"

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "any"
    source_ips = ["79.42.55.76/32"]
  }

  rule {
    direction       = "out"
    protocol        = "tcp"
    port            = "any"
    destination_ips = ["0.0.0.0/0"]
  }
}
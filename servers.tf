resource "hcloud_server" "web_server" {
  name         = "web-server"
  image        = "ubuntu-26.04"
  server_type  = "cx23"
  firewall_ids = [hcloud_firewall.firewall.id]
  ssh_keys     = [hcloud_ssh_key.ssh_key.id]
  user_data    = <<-EOF
	#cloud-config
	package_update: true
	packages:
	  - nginx
	runcmd:
	  - systemctl enable --now nginx
	EOF
}

resource "hcloud_ssh_key" "ssh_key" {
  name       = "ssh-key"
  public_key = trimspace(var.ssh_public_key)
}
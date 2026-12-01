resource "hcloud_server" "web-server" {
  name         = "web-server"
  image        = "ubuntu-26.04"
  server_type  = "cx23"
  firewall_ids = [ hcloud_firewall.firewall.id ]
  ssh_keys     = [ hcloud_ssh_key.notebook_ssh_key.id ]
  user_data    = <<-EOF
	#cloud-config
	package_update: true
	packages:
	  - nginx
	runcmd:
	  - systemctl enable --now nginx
	EOF

}

resource "hcloud_ssh_key" "notebook_ssh_key" {
  name       = "notebook_ssh_key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

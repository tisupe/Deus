terraform {
  required_providers {
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = "~> 0.9"
    }
  }
}
provider "libvirt" {
  uri = "qemu:///system"
}
resource "libvirt_network" "lab" {
  name = "lab"
  forward = {
    mode = "nat"
  }
  bridge = {
    name = "lab"
  }
  ips = [
    {
      address = "192.168.130.1"
      netmask = "255.255.255.0"
      dhcp = {
        ranges = [
          {
            start = "192.168.130.100"
            end   = "192.168.130.200"
          }
        ]
      }
    }
  ]
}

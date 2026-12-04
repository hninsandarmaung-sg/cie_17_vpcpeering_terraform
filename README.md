# cie_17_vpcpeering_terraform
VPC Peering with Terraform local and Remote testing

#CIDR
Backend NW : 192.168.0.0/16 \n
Frondend NW : 10.0.0.0/16


![vpc peering intra region.](image.png)

#Deployment order
01: backend-network     [ vpc]
02: frontend-network    [ vpc, vpc peering]
03: frontend-security   [ sg for network]
04: backend-security    [ sg for network]
05: frontend-compute    [ Ec2, Keypair , EIPs]
06: backend-compute     [ Ec2, Keypair , EIPs]



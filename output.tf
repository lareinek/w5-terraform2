output "my-vpc-id" {

  value = aws_vpc.My-aws_vpc

}

output "public1-id" {
   value = aws_subnet.public1.id
}
output "public2.id" {
   value = aws_subnet.public2.id
  
}


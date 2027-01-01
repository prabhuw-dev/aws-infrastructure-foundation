data "aws_alb_target_group" "alb_tg" {

}

output "alb_tg" {
  value = aws_alb_target_group.alb_tg
}

output "alb_sg" {
  value = aws_security_group.alb_sg
}

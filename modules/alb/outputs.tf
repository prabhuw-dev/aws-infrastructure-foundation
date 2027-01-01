output "alb_tg_arn" {
  value = aws_alb_target_group.alb_tg.arn
}

output "alb_sg_id" {
  value = aws_security_group.alb_sg.id
}

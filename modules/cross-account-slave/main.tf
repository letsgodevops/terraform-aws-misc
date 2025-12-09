data "aws_iam_policy_document" "this" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "AWS"
      identifiers = var.master_account_ids
    }
  }
}

resource "aws_iam_role" "this" {
  name               = var.iam_role_name
  path               = var.iam_path
  assume_role_policy = data.aws_iam_policy_document.this.json

  tags = {
    Creator = "terraform"
  }
}

resource "aws_iam_role_policy_attachment" "this" {
  count      = var.policy_arn != null ? 1 : 0
  role       = aws_iam_role.this.name
  policy_arn = var.policy_arn
}

resource "aws_iam_role_policy_attachment" "multiple" {
  count      = length(var.policy_arns)
  role       = aws_iam_role.this.name
  policy_arn = element(var.policy_arns, count.index)
}

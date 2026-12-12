remote_state {
  backend = "s3"

  config = {
    bucket       = "aws-terragrunt-state-schuschii-2026"
    key          = "${path_relative_to_include()}/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}
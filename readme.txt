I have added the access_key and secret_key in envionment variables and removed from here for security reasons.

To set environment variables in windows, use below commands in cmd:
$env:TF_VAR_access_key = "your_aws_access_key"
$env:TF_VAR is used to set environment variables for terraform. you can also set these variables in powershell profile for persistence.

To set environment variables in linux, use below commands in terminal:
export TF_VAR_access_key="your_aws_access_key"
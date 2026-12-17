az login

посмотреть какие подписки есть
az account list --output table

посмотреть какой подписка 
az account show

Переключит подписка
az account set --subscription "<Имя или SubscriptionId>"


Найдите регион, где нужный SKU не заблокирован для подписки:
az vm list-skus --size Standard_B2ats_v2 --all --query "[].{Region:locations[0], Reason:restrictions[0].reasonCode}" -o table | findstr /V /C:"NotAvailableForSubscription"

Проверьте квоту в выбранном регионе (чтобы убедиться, что нужные vCPU свободны):
az vm list-usage --location <регион_из_шага_2> -o table


terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform destroy

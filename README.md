# GitHub через Terraform

Проект описывает публичный devops-terraform-lab, защиту main, приглашение проверяющего и учебный webhook. Для текущего запуска использованы Terraform 1.12.2 и integrations/github 6.13.0 на Linux amd64. При проверке версии 6.7.2 возник InternalValidate в github_actions_secret. Файл блокировки содержит проверенную для Linux версию.

## Воспроизведение

Для своего нового проекта выберите свободное имя в main.tf. Для работы с существующим проектом сначала восстановите защищённый state или импортируйте объекты. Клонирование исходников не восстанавливает state.

```bash
umask 077
cp terraform.tfvars.example terraform.tfvars
read -rs -p "GitHub token " GITHUB_TOKEN
export GITHUB_TOKEN
terraform init
terraform fmt -check
terraform validate
terraform plan -out=lab.tfplan
terraform show lab.tfplan
```

Заполните переменные до планирования. Укажите владельца, адрес учебного HTTPS-приёмника и логин согласившегося проверяющего. При пустом логине приглашение не отправляется. Для проверки с коллаборатором ожидается добавление только reviewer[0]. Доступ возникает после принятия приглашения.

После проверки адресов и действий в плане выполните

```bash
terraform apply lab.tfplan
terraform state list
terraform plan -detailed-exitcode
echo $?
rm -f lab.tfplan
unset GITHUB_TOKEN
```

Правило main требует одобрения даже для владельца. После первого одобрения внесите содержательное изменение в ветку test/protection, проверьте сброс и дождитесь повторного одобрения. Для webhook использованы только учебные события. После эксперимента active оставлено false. В state и планах есть закрытые значения.

После защиты при сохранении репозитория удалите из HCL объявление webhook, приглашения и правила защиты вместе с лишними переменными. Проверьте план удаления и отсутствие удаления самого репозитория. Доступ к секретам и state ограничьте владельцем.

# ПР4 — Jenkins Pipeline

Учебный статический сайт. В публичный GitHub-репозиторий загрузите четыре исходных файла (`index.html`, `styles.css`, `test.sh`, `Jenkinsfile`) и этот README в корень ветки `main`.

## Jenkins через Docker Desktop

Откройте PowerShell с запущенным Docker Desktop в режиме Linux-контейнеров:

```powershell
docker volume create mrpo-pr4-jenkins
docker run -d --name mrpo-pr4-jenkins -p 127.0.0.1:8080:8080 -v mrpo-pr4-jenkins:/var/jenkins_home jenkins/jenkins:lts-jdk21
docker ps --filter name=mrpo-pr4-jenkins
docker exec mrpo-pr4-jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Последняя команда предназначена для первого входа. Откройте http://localhost:8080, разблокируйте Jenkins, установите рекомендуемые плагины и создайте локального администратора. Пароль не вставляйте в отчёт.

## Задание Jenkins

1. **New Item → Pipeline**, имя `MRPO-PR4`.
2. **Definition → Pipeline script from SCM**, **SCM → Git**.
3. Введите HTTPS-адрес своего публичного репозитория. **Branch Specifier** — `*/main`, **Script Path** — `Jenkinsfile`.
4. Нажмите **Save → Build Now**. В **Console Output** проверьте checkout, сообщение `PASS` и строку `Finished: SUCCESS`. На странице сборки найдите `mrpo-pr4-site.tar.gz` в **Artifacts**.

## Снимки для отчёта

1. Список файлов в корне ветки `main` на GitHub.
2. `docker ps --filter name=mrpo-pr4-jenkins` с работающим контейнером.
3. Настройки **Pipeline script from SCM** с Git URL, веткой и Script Path.
4. Страница сборки с успешным статусом и сохранённым архивом.
5. **Console Output** с Git-ревизией, этапами, сообщением PASS и `Finished: SUCCESS`.

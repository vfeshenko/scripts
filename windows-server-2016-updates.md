# Windows Server 2016 Updates - DDC01

Список обновлений для воспроизведения системы DDC01 на Windows Server 2016.

## Сводная информация

- **Сервер:** DDC01
- **ОС:** Windows Server 2016
- **Последнее обновление:** 27.10.2022 (KB5016623)
- **Всего обновлений:** 24

## Порядок установки обновлений

Рекомендуется устанавливать обновления в хронологическом порядке. После установки каждого крупного пакета обновлений рекомендуется перезагрузка.

### 2020 год

| KB | Тип | Дата установки | Описание | Ссылка |
|---|---|---|---|---|
| KB4523204 | Security Update | 13.02.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4523204) |
| KB4539571 | Security Update | 11.03.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4539571) |
| KB4486153 | Update | 07.04.2020 | .NET Framework Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4486153) |
| KB4549947 | Security Update | 16.04.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4549947) |
| KB4562562 | Security Update | 10.06.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4562562) |
| KB4558997 | Security Update | 15.07.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4558997) |
| KB4566424 | Security Update | 13.08.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4566424) |
| KB4570332 | Security Update | 10.09.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4570332) |
| KB4577667 | Security Update | 14.10.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4577667) |
| KB4587735 | Security Update | 11.11.2020 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4587735) |

### 2021 год

| KB | Тип | Дата установки | Описание | Ссылка |
|---|---|---|---|---|
| KB4535680 | Security Update | 13.01.2021 | Secure Boot DBX Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4535680) |
| KB4598480 | Security Update | 13.01.2021 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4598480) |
| KB4601393 | Security Update | 10.02.2021 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4601393) |
| KB5000859 | Security Update | 10.03.2021 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5000859) |
| KB5001404 | Security Update | 14.04.2021 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5001404) |
| KB5003243 | Security Update | 12.05.2021 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5003243) |

### 2022 год

| KB | Тип | Дата установки | Описание | Ссылка |
|---|---|---|---|---|
| KB5013626 | Update | 21.07.2022 | Servicing Stack Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5013626) |
| KB4589208 | Update | 21.07.2022 | Intel Microcode Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB4589208) |
| KB5005112 | Security Update | 21.07.2022 | Cumulative Security Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5005112) |
| KB5014797 | Update | 21.07.2022 | .NET Framework Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5014797) |
| KB5012170 | Security Update | 11.08.2022 | Secure Boot DBX Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5012170) |
| KB5015896 | Update | 11.08.2022 | Servicing Stack Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5015896) |
| KB5017400 | Update | 12.10.2022 | Servicing Stack Update | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5017400) |
| KB5016623 | Security Update | 27.10.2022 | Cumulative Security Update (October 2022) | [Скачать](https://www.catalog.update.microsoft.com/Search.aspx?q=KB5016623) |

## Минимальный набор обновлений

Для быстрого воспроизведения системы можно установить только ключевые обновления:

### Обязательные обновления (в порядке установки):

1. **KB5017400** - Servicing Stack Update (необходим для установки последующих обновлений)
2. **KB5016623** - Cumulative Security Update October 2022 (включает большинство предыдущих исправлений безопасности)
3. **KB5012170** - Secure Boot DBX Update
4. **KB4535680** - Secure Boot DBX Update (более ранняя версия)
5. **KB4589208** - Intel Microcode Update
6. **KB5014797** - .NET Framework Update
7. **KB4486153** - .NET Framework Update

## PowerShell скрипт для проверки установленных обновлений

```powershell
# Список KB для проверки
$requiredKBs = @(
    "KB5013626", "KB4486153", "KB4523204", "KB4535680", "KB4539571",
    "KB4549947", "KB4558997", "KB4562562", "KB4566424", "KB4570332",
    "KB4577667", "KB4587735", "KB4589208", "KB4598480", "KB4601393",
    "KB5000859", "KB5001404", "KB5003243", "KB5005112", "KB5012170",
    "KB5016623", "KB5014797", "KB5015896", "KB5017400"
)

# Получение установленных обновлений
$installedUpdates = Get-HotFix | Select-Object -ExpandProperty HotFixID

# Проверка каждого KB
Write-Host "=== Проверка обновлений DDC01 ===" -ForegroundColor Cyan
foreach ($kb in $requiredKBs) {
    if ($installedUpdates -contains $kb) {
        Write-Host "[OK] $kb установлен" -ForegroundColor Green
    } else {
        Write-Host "[MISSING] $kb НЕ установлен" -ForegroundColor Red
    }
}

# Сводка
$installed = ($requiredKBs | Where-Object { $installedUpdates -contains $_ }).Count
Write-Host "`nУстановлено: $installed из $($requiredKBs.Count)" -ForegroundColor Yellow
```

## PowerShell скрипт для скачивания обновлений

```powershell
# Создание папки для загрузки
$downloadPath = "C:\Updates\DDC01"
New-Item -ItemType Directory -Path $downloadPath -Force

# Список KB для скачивания
$kbList = @(
    "KB5013626", "KB4486153", "KB4523204", "KB4535680", "KB4539571",
    "KB4549947", "KB4558997", "KB4562562", "KB4566424", "KB4570332",
    "KB4577667", "KB4587735", "KB4589208", "KB4598480", "KB4601393",
    "KB5000859", "KB5001404", "KB5003243", "KB5005112", "KB5012170",
    "KB5016623", "KB5014797", "KB5015896", "KB5017400"
)

Write-Host "Откройте следующие ссылки для загрузки обновлений:" -ForegroundColor Cyan
foreach ($kb in $kbList) {
    $url = "https://www.catalog.update.microsoft.com/Search.aspx?q=$kb+Windows+Server+2016"
    Write-Host $url
}
```

## Примечания

1. **Servicing Stack Updates (SSU)** должны устанавливаться первыми
2. **Cumulative Updates** содержат все предыдущие исправления безопасности для данного месяца
3. Некоторые обновления могут быть заменены более новыми версиями
4. При установке на чистую систему достаточно установить последний Cumulative Update (KB5016623) после SSU
5. Обновления .NET Framework и Intel Microcode устанавливаются отдельно

## Информация о пользователях, установивших обновления

| Пользователь | Количество обновлений |
|---|---|
| NT AUTHORITY\SYSTEM | 22 |
| DVL\AlexS | 1 |
| DVL\AlexK | 1 |

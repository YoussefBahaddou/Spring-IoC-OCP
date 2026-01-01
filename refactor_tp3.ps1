$projectRoot = "c:\DEV\Lechgar\DrissLechgarRepo\SeleniumScripts\downloads\TP-3 ( id 155 )\TP-3-Spring-IoC-OCP-main"
$srcMainJava = "$projectRoot\src\main\java"
$basePackagePath = "$srcMainJava\com\example"
$newPackagePath = "$srcMainJava\com\youssef\ioc"

# 1. Update POM
$pomPath = "$projectRoot\pom.xml"
(Get-Content $pomPath) -replace "com.example", "com.youssef" `
                       -replace "tp2_Spring_IoC", "tp3-spring-ioc" `
                       -replace "<name>tp2_Spring_IoC</name>", "<name>TP3 Spring IoC</name>" | Set-Content $pomPath

# 2. Rename Packages and Files (Move content first)
# Create new directory structure
New-Item -ItemType Directory -Force -Path "$newPackagePath\persistence" | Out-Null
New-Item -ItemType Directory -Force -Path "$newPackagePath\service" | Out-Null
New-Item -ItemType Directory -Force -Path "$newPackagePath\config" | Out-Null

# Move and Rename DAO -> persistence
Move-Item "$basePackagePath\dao\IDao.java" "$newPackagePath\persistence\IDataService.java" -Force
Move-Item "$basePackagePath\dao\DaoImpl.java" "$newPackagePath\persistence\DatabaseDataService.java" -Force
Move-Item "$basePackagePath\dao\DaoImpl2.java" "$newPackagePath\persistence\CloudDataService.java" -Force
Move-Item "$basePackagePath\dao\DaoFile.java" "$newPackagePath\persistence\FileDataService.java" -Force
Move-Item "$basePackagePath\dao\DaoApi.java" "$newPackagePath\persistence\RestDataService.java" -Force

# Move and Rename Metier -> service
Move-Item "$basePackagePath\metier\IMetier.java" "$newPackagePath\service\ICalculatorService.java" -Force
Move-Item "$basePackagePath\metier\MetierImpl.java" "$newPackagePath\service\CalculatorServiceImpl.java" -Force

# Move and Rename Config -> config
Move-Item "$basePackagePath\config\DaoAliasConfig.java" "$newPackagePath\config\BeanAliasConfig.java" -Force
Move-Item "$basePackagePath\config\PropertyDrivenConfig.java" "$newPackagePath\config\AppConfig.java" -Force

# Move and Rename Presentation -> root ioc
Move-Item "$basePackagePath\presentation\Presentation2.java" "$newPackagePath\AppRunner.java" -Force

# Remove old directories
Remove-Item "$srcMainJava\com\example" -Recurse -Force

# 3. Update Content of Java Files
$javaFiles = Get-ChildItem -Path $newPackagePath -Recurse -Filter *.java

foreach ($file in $javaFiles) {
    $content = Get-Content $file.FullName

    # Package updates
    $content = $content -replace "package com.example.dao;", "package com.youssef.ioc.persistence;"
    $content = $content -replace "package com.example.metier;", "package com.youssef.ioc.service;"
    $content = $content -replace "package com.example.config;", "package com.youssef.ioc.config;"
    $content = $content -replace "package com.example.presentation;", "package com.youssef.ioc;"
    
    # Import updates
    $content = $content -replace "import com.example.dao.*;", "import com.youssef.ioc.persistence.*;"
    $content = $content -replace "import com.example.dao.IDao;", "import com.youssef.ioc.persistence.IDataService;"
    $content = $content -replace "import com.example.metier.IMetier;", "import com.youssef.ioc.service.ICalculatorService;"
    $content = $content -replace "import com.example.metier.MetierImpl;", "import com.youssef.ioc.service.CalculatorServiceImpl;"

    # Class Name updates
    $content = $content -replace "IDao", "IDataService"
    $content = $content -replace "DaoImpl2", "CloudDataService"
    $content = $content -replace "DaoImpl", "DatabaseDataService"
    $content = $content -replace "DaoFile", "FileDataService"
    $content = $content -replace "DaoApi", "RestDataService"
    
    $content = $content -replace "IMetier", "ICalculatorService"
    $content = $content -replace "MetierImpl", "CalculatorServiceImpl"
    
    $content = $content -replace "DaoAliasConfig", "BeanAliasConfig"
    $content = $content -replace "PropertyDrivenConfig", "AppConfig"
    
    $content = $content -replace "Presentation2", "AppRunner"

    # Context / Annotations References
    $content = $content -replace '"dao"', '"dataService"'
    $content = $content -replace '"metier"', '"calculatorService"'
    
    # Logic updates
    # DatabaseDataService (was DaoImpl) return 100.0 -> 500.0
    if ($file.Name -eq "DatabaseDataService.java") {
        $content = $content -replace "return 100.0;", "return 500.0;"
    }
    # CloudDataService (was DaoImpl2) return 200.0 -> 800.0
    if ($file.Name -eq "CloudDataService.java") {
        $content = $content -replace "return 200.0;", "return 800.0;"
    }
    # CalculatorServiceImpl (was MetierImpl) * 2 -> * 10
    if ($file.Name -eq "CalculatorServiceImpl.java") {
        $content = $content -replace "\* 2;", "* 10;"
    }

    # Remove comments (Simple regex for single line, block comments are harder in pure powershell replace regex without reading whole file as string)
    # Reading as string for multi-line regex
    $rawContent = [System.IO.File]::ReadAllText($file.FullName)
    
    # Apply replacements on raw content again to be safe if Get-Content split lines
    $rawContent = $rawContent -replace "package com.example.dao;", "package com.youssef.ioc.persistence;" `
                              -replace "package com.example.metier;", "package com.youssef.ioc.service;" `
                              -replace "package com.example.config;", "package com.youssef.ioc.config;" `
                              -replace "package com.example.presentation;", "package com.youssef.ioc;" `
                              -replace "import com.example.dao.*;", "import com.youssef.ioc.persistence.*;" `
                              -replace "import com.example.dao.IDao;", "import com.youssef.ioc.persistence.IDataService;" `
                              -replace "import com.example.metier.IMetier;", "import com.youssef.ioc.service.ICalculatorService;" `
                              -replace "import com.example.metier.MetierImpl;", "import com.youssef.ioc.service.CalculatorServiceImpl;" `
                              -replace "IDao", "IDataService" `
                              -replace "DaoImpl2", "CloudDataService" `
                              -replace "DaoImpl", "DatabaseDataService" `
                              -replace "DaoFile", "FileDataService" `
                              -replace "DaoApi", "RestDataService" `
                              -replace "IMetier", "ICalculatorService" `
                              -replace "MetierImpl", "CalculatorServiceImpl" `
                              -replace "DaoAliasConfig", "BeanAliasConfig" `
                              -replace "PropertyDrivenConfig", "AppConfig" `
                              -replace "Presentation2", "AppRunner" `
                              -replace '"dao"', '"dataService"' `
                              -replace '"metier"', '"calculatorService"'

    if ($file.Name -eq "DatabaseDataService.java") { $rawContent = $rawContent -replace "return 100.0;", "return 500.0;" }
    if ($file.Name -eq "CloudDataService.java") { $rawContent = $rawContent -replace "return 200.0;", "return 800.0;" }
    if ($file.Name -eq "CalculatorServiceImpl.java") { $rawContent = $rawContent -replace "\* 2;", "* 10;" }

    # Remove Block Comments
    $rawContent = [Regex]::Replace($rawContent, "/\*[\s\S]*?\*/", "")
    # Remove Single Line Comments
    $rawContent = [Regex]::Replace($rawContent, "//.*", "")

    [System.IO.File]::WriteAllText($file.FullName, $rawContent)
}


# 4. Update README.md
$readmePath = "$projectRoot\README.md"
Set-Content -Path $readmePath -Value "# TP-3 Spring IoC

## Description
Project demonstrating Spring Inversion of Control (IoC) and Open/Closed Principle (OCP).
Refactored and maintained by **Youssef Bahaddou**.

## Features
- Dependency Injection
- Interface-based design
- Configuration management

## Author
Youssef Bahaddou
"

Write-Host "Refactoring Complete!"

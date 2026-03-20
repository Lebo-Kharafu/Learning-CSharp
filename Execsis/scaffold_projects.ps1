$base = "c:\Users\LeboK\Documents\Repos\Github\C#\Execsis"
$sln  = "$base\Execsis.sln"
$ok   = 0
$fail = 0

function New-Project($rel, $tpl, $name) {
    $outDir = "$base\$rel"
    Write-Host "`n[$tpl] $name -> $rel" -ForegroundColor Yellow
    switch ($tpl) {
        "console" { dotnet new console --name $name --output $outDir --force }
        "classlib"{ dotnet new classlib --name $name --output $outDir --force }
        "webapi"  { dotnet new webapi  --name $name --output $outDir --force --use-controllers --no-openapi }
        "mvc"     { dotnet new mvc     --name $name --output $outDir --force --no-openapi }
        "xunit"   { dotnet new xunit   --name $name --output $outDir --force }
    }
    if ($LASTEXITCODE -eq 0) {
        $global:ok++
        $proj = "$outDir\$name.csproj"
        if (Test-Path $proj) {
            dotnet sln $sln add $proj | Out-Null
            Write-Host "  -> added to solution" -ForegroundColor DarkGreen
        }
    } else {
        $global:fail++
        Write-Warning "  FAILED: $rel"
    }
}

Write-Host "=== Scaffolding Execsis projects ===" -ForegroundColor Cyan

# ── Section 1: C# Fundamentals ────────────────────────────────────────────────
New-Project "01_CSharpFundamentals\01_IntroductionToCSharp"       console "IntroductionToCSharp"
New-Project "01_CSharpFundamentals\02_DotNetStandard"             console "DotNetStandard"
New-Project "01_CSharpFundamentals\03_Tooling"                    console "Tooling"
New-Project "01_CSharpFundamentals\04_YourFirstCSharpProgram"     console "YourFirstCSharpProgram"
New-Project "01_CSharpFundamentals\05_LanguageBasicsPart1"        console "LanguageBasicsPart1"
New-Project "01_CSharpFundamentals\06_Types"                      console "Types"
New-Project "01_CSharpFundamentals\07_ClassesAndStructs"          console "ClassesAndStructs"
New-Project "01_CSharpFundamentals\08_ObjectOrientation"          console "ObjectOrientation"
New-Project "01_CSharpFundamentals\09_ComplexTypes"               console "ComplexTypes"
New-Project "01_CSharpFundamentals\10_LanguageBasicsPart2"        console "LanguageBasicsPart2"
New-Project "01_CSharpFundamentals\11_Events"                     console "Events"
New-Project "01_CSharpFundamentals\12_Generics"                   console "Generics"
New-Project "01_CSharpFundamentals\13_IteratorsAndLinq"           console "IteratorsAndLinq"
New-Project "01_CSharpFundamentals\14_Attributes"                 console "Attributes"
New-Project "01_CSharpFundamentals\15_Lambdas"                    console "Lambdas"
New-Project "01_CSharpFundamentals\16_Reflection"                 console "Reflection"
New-Project "01_CSharpFundamentals\17_ErrorHandling"              console "ErrorHandling"
New-Project "01_CSharpFundamentals\18_RetrievingAndModifyingData" console "RetrievingAndModifyingData"
New-Project "01_CSharpFundamentals\19_Serialization"              console "Serialization"
New-Project "01_CSharpFundamentals\20_ThreadingAndAsync"          console "ThreadingAndAsync"
New-Project "01_CSharpFundamentals\21_Assemblies"                 console "Assemblies"
New-Project "01_CSharpFundamentals\22_FileSystem"                 console "FileSystem"
New-Project "01_CSharpFundamentals\23_ObjectLifecycleAndMemory"   console "ObjectLifecycleAndMemory"
New-Project "01_CSharpFundamentals\24_IntroductionToTesting"      xunit   "IntroductionToTesting"

# ── Section 2: Introduction to .NET Core ─────────────────────────────────────
New-Project "02_IntroductionToDotNetCore\01_IntroductionToDotNetCore" console "IntroductionToDotNetCore"
New-Project "02_IntroductionToDotNetCore\02_NuGet"                    console "NuGet"
New-Project "02_IntroductionToDotNetCore\03_EntityFrameworkCore"      console "EntityFrameworkCore"
New-Project "02_IntroductionToDotNetCore\04_TheMvcPattern"            mvc     "TheMvcPattern"
New-Project "02_IntroductionToDotNetCore\05_Controllers"              webapi  "Controllers"
New-Project "02_IntroductionToDotNetCore\06_Views"                    mvc     "Views"
New-Project "02_IntroductionToDotNetCore\07_Models"                   webapi  "Models"
New-Project "02_IntroductionToDotNetCore\08_AspNetCoreWebApi"         webapi  "AspNetCoreWebApi"
New-Project "02_IntroductionToDotNetCore\09_SwaggerHelpPages"         webapi  "SwaggerHelpPages"
New-Project "02_IntroductionToDotNetCore\10_UnitTestsForWebApis"      xunit   "UnitTestsForWebApis"

# ── Section 3: Advanced C# Concepts ──────────────────────────────────────────
New-Project "03_AdvancedCSharpConcepts\01_PerformanceInCSharp"     console "PerformanceInCSharp"
New-Project "03_AdvancedCSharpConcepts\02_BenchmarkingAndMetrics"  console "BenchmarkingAndMetrics"
New-Project "03_AdvancedCSharpConcepts\03_TheGarbageCollector"     console "TheGarbageCollector"
New-Project "03_AdvancedCSharpConcepts\04_AsynchronousProgramming" console "AsynchronousProgramming"
New-Project "03_AdvancedCSharpConcepts\05_ProfilingAndTools"       console "ProfilingAndTools"
New-Project "03_AdvancedCSharpConcepts\06_OptimisingAnExistingApp" console "OptimisingAnExistingApp"

# ── Section 4: Building Microservices ────────────────────────────────────────
New-Project "04_BuildingMicroservices\01_Introduction"                webapi "Intro"
New-Project "04_BuildingMicroservices\02_GettingStarted"              webapi "GettingStarted"
New-Project "04_BuildingMicroservices\03_DesigningServiceLayers"      webapi "DesigningServiceLayers"
New-Project "04_BuildingMicroservices\04_CreatingTheApplication"      webapi "CreatingTheApplication"
New-Project "04_BuildingMicroservices\05_ConfiguringWizardEmporiumUser" webapi "WizardEmporiumUser"
New-Project "04_BuildingMicroservices\06_BuildingTheAccountRepo"      webapi "AccountRepo"
New-Project "04_BuildingMicroservices\07_BuildingTheAccountService"   webapi "AccountService"
New-Project "04_BuildingMicroservices\08_AccountControllerSetup"      webapi "AccountController"
New-Project "04_BuildingMicroservices\09_ConfigureDI"                 webapi "ConfigureDI"
New-Project "04_BuildingMicroservices\10_BuildingWizardEmporiumStore" webapi "WizardEmporiumStore"
New-Project "04_BuildingMicroservices\11_CreatingTheStoreService"     webapi "StoreService"
New-Project "04_BuildingMicroservices\12_CreatingTheStoreController"  webapi "StoreController"
New-Project "04_BuildingMicroservices\13_BuildingTheFinalMicroservice" webapi "DeliveryService"
New-Project "04_BuildingMicroservices\14_CreatingTheDeliveryController" webapi "DeliveryController"
New-Project "04_BuildingMicroservices\15_BuildingTheApiGateway"       webapi "ApiGateway"
New-Project "04_BuildingMicroservices\16_DockerizeTheMicroservices"   webapi "DockerizeServices"

# ── Add the pre-existing ClassLibraryDemo ────────────────────────────────────
$clDemo = "$base\01_CSharpFundamentals\02_DotNetStandard\ClassLibraryDemo\ClassLibraryDemo.csproj"
if (Test-Path $clDemo) {
    dotnet sln $sln add $clDemo | Out-Null
    Write-Host "`n[EXISTING] ClassLibraryDemo added to solution" -ForegroundColor DarkGreen
}

# ── Clean up the lone HelloTest project from earlier manual test ─────────────
$helloCsproj = "$base\01_CSharpFundamentals\01_IntroductionToCSharp\HelloTest.csproj"
if (Test-Path $helloCsproj) {
    Remove-Item $helloCsproj -Force
    Write-Host "Removed stale HelloTest.csproj" -ForegroundColor DarkYellow
}

# ── Summary ──────────────────────────────────────────────────────────────────
Write-Host "`n=== DONE: $ok created, $fail failed ===" -ForegroundColor Cyan

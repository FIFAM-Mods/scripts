@echo off
rem Compiles the scripts straight into the game's script folder, replacing the files there.
rem A script that fails to compile leaves its old file in the game folder untouched.
setlocal
cd /d "%~dp0"
set "OUT=D:\Games\FIFA Manager 13\script"
if not exist "%OUT%\" (
    echo Game script folder not found: %OUT%
    exit /b 1
)
set FAILED=0

call :compile "AfricaCup.ucpsc"               "AfricaCup.txt"
call :compile "AsiaCup.ucpsc"                 "AsiaCup.txt"
call :compile "ContinentalAfrica.ucpsc"       "Continental - Africa.txt"
call :compile "ContinentalAsia.ucpsc"         "Continental - Asia.txt"
call :compile "ContinentalEurope.ucpsc"       "Continental - Europe.txt"
call :compile "ContinentalNorthAmerica.ucpsc" "Continental - North America.txt"
call :compile "ContinentalOceania.ucpsc"      "Continental - Oceania.txt"
call :compile "ContinentalSouthAmerica.ucpsc" "Continental - South America.txt"
call :compile "CopaAmerica.ucpsc"             "CopaAmerica.txt"
call :compile "EC.ucpsc"                      "EuropeanChampionship.txt"
call :compile "EC.ucpsc"                      "EuropeanChampionshipQualification.txt"
call :compile "NamCup.ucpsc"                  "NorthAmericaCup.txt"
call :compile "OFCCup.ucpsc"                  "OFCCup.txt"
call :compile "U20WC.ucpsc"                   "WorldCupU20.txt"
call :compile "WorldCup.ucpsc"                "WorldCup.txt"
call :compile "WorldCup.ucpsc"                "WorldCupQualification.txt"

if %FAILED%==1 (
    echo.
    echo Some scripts failed to compile; their files in the game folder were not changed.
    exit /b 1
)
exit /b 0

:compile
"%~dp0ScriptCompilerCLI.exe" -i %1 -o "%OUT%\%~2" || set FAILED=1
exit /b

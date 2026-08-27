@echo off
@rem first parameter is the directory to change to.

if NOT "%~1"=="" cd %~dp1
@rem execute the perl script in the directory that contains this batch file, not the current directory.
perl %~dp0\randjes.pl

pause


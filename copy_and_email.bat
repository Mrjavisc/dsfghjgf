@echo off
REM Script to copy images from Pictures to Temp\Images and send via email

REM Create destination directory if it doesn't exist
if not exist "C:\Temp\Images" mkdir "C:\Temp\Images"

REM Copy all files from Pictures to Temp\Images
xcopy "C:\Users\Hp\Pictures\*.*" "C:\Temp\Images\" /Y /I

REM Send email with attachments using PowerShell
powershell -ExecutionPolicy Bypass -Command ^
"$smtpServer = 'smtp.gmail.com'; ^
$smtpPort = 587; ^
$username = 'usarjavi@gmail.com'; ^
$password = 'YOUR_PASSWORD_HERE'; ^
$from = 'usarjavi@gmail.com'; ^
$to = 'usarjavi@gmail.com'; ^
$subject = 'Copied Images'; ^
$body = 'Attached are the copied images.'; ^
$attachments = Get-ChildItem 'C:\Temp\Images\*' | Select-Object -ExpandProperty FullName; ^
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force; ^
$credential = New-Object System.Management.Automation.PSCredential ($username, $securePassword); ^
Send-MailMessage -From $from -To $to -Subject $subject -Body $body -SmtpServer $smtpServer -Port $smtpPort -UseSsl -Credential $credential -Attachments $attachments; ^
Write-Host 'Email sent successfully.'"
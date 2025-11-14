@echo off
echo Updating hosts file...
set "hostspath=%SystemRoot%\System32\drivers\etc\hosts"

:: backup first
copy %hostspath% %hostspath%.bak >nul

:: add blocked sites
echo 127.0.0.1 facebook.com >> %hostspath%
echo 127.0.0.1 www.facebook.com >> %hostspath%
echo 127.0.0.1 instagram.com >> %hostspath%
echo 127.0.0.1 www.instagram.com >> %hostspath%
echo 127.0.0.1 tiktok.com >> %hostspath%
echo 127.0.0.1 www.tiktok.com >> %hostspath%
echo 127.0.0.1 x.com >> %hostspath%
echo 127.0.0.1 www.x.com >> %hostspath%
echo 127.0.0.1 twitter.com >> %hostspath%
echo 127.0.0.1 www.twitter.com >> %hostspath%
echo 127.0.0.1 spotify.com >> %hostspath%
echo 127.0.0.1 www.spotify.com >> %hostspath%

ipconfig /flushdns
echo Done.
pause

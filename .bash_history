clear
mkdir student-registration
cd student-registration/
vim index.html
vim style.css
vim script.js
vim db.php
vim submit.php
vim database.sql
sudo apt update
sudo apt install apache2 -y
sudo systemctl enable --now apache2
sudo systemctl status apache2
sudo apt install php libapache2-mod-php php-mysql -y
sudo systemctl restart apache2
sudo mkdir -p /var/www/html/student-registration
sudo cp -r ~/student-registration/* /var/www/html/student-registration/
sudo chown -R ubuntu:www-data /var/www/html/student-registration
sudo systemctl status mysql
sudo systemctl start mysql
sudo apt update
sudo apt install mysql-server -y
sudo systemctl start mysql
sudo systemctl enable mysql
sudo mysql
sudo systemctl restart apache2
sudo systemctl status mysql --no-pager
php -m | grep -i mysql
sudo mysql -e "SHOW DATABASES;"
sudo mysql -e "USE student_registration; SHOW TABLES;"
mysql -u studentuser -p
sudo nano
sudo vim /var/www/html/student-registration/db.php
mysql -u studentuser -p
sudo systemctl restart apache2
sudo mysql
history
sudo systemctl restart apache2
sudo mysql
exit
vim index.html
cd student-registration/
vim index.html 
history
sudo apt update
sudo systemctl restart apache2
ls -la /var/www/html/
ls -la /var/www/html/student-registration/
sudo vim /var/www/html/student-registration/index.html
echo "# student-registration" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/minhajcp2003-svg/student-registration.git
git push -u origin main
echo "# student-registration" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/minhajcp2003-svg/student-registration.git
git push -u origin main
sudo apt update

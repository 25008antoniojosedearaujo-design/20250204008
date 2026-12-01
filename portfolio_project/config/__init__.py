import pymysql
pymysql.version_info = (2, 2, 1, "final", 0)
pymysql.install_as_MySQLdb()

# MariaDB 10.4 (XAMPP) la'ós versaun oficial Django 5.2, maibé funsiona ba projetu ida ne'e
from django.db.backends.mysql.base import DatabaseWrapper
DatabaseWrapper.check_database_version_supported = lambda self: None
<div align="center">
<p align="center">
  <a href="README.md">中文</a> | <span>English</span>
</p>
</div>
<h4 align="center">A lightweight, high-performance, rapid development framework based on PHP and MySQL.</h4>


### Introduction

`SWIFTADMIN` is an HTTP service framework based on webman + Layui, providing a simple and easy-to-use (permission-based) backend management system.

It features minimalist encapsulation and extension, making it particularly suitable for small and medium-sized enterprises and individual webmasters to develop web sites or HTTP interfaces. It supports many features such as routing, middleware, multiple applications, custom processes, and direct compatibility with existing composer project components without modification. It has the characteristics of low learning cost, simplicity and ease of use, ultra-high performance, and ultra-high stability.

<font color="#dd0000">Why choose SWIFTADMIN?</font>

If you are familiar with frameworks such as ThinkPHP/Laravel/Yii2, you can get started with SWIFTADMIN quickly, because SWIFTADMIN completely reuses the composer packages of these frameworks. The code is written in the same way, but the performance can be improved by more than 10 times.

Running in PHPCLI mode:

Provides `Workerman\Coroutine` class, the bottom layer automatically adapts to Swoole, Swow, Fiber coroutines.

Provides coroutine-related components, such as Context, Channel, Barrier, Parallel, WaitGroup, Locker, Pool, etc. The bottom layer automatically adapts to Swoole, Swow, Fiber coroutines.

<font color="#dd0000">Note: Coroutines will not be used automatically after upgrading. You need to set `eventLoop` to enable coroutines. Direct upgrades have no impact on the business. For more details, please see the FAQ below: Be sure to read it, be sure to read it, be sure to read it. Important things are said three times!!!</font>

### Software Architecture

| Dependency          | Version   | Description                                                     |
|---------------------|-----------|:----------------------------------------------------------------|
| PHP                 | >= 8.1    | Minimum support for PHP 8.1                                     |
| WebMan              | >= 2.1    | Based on the powerful core of workerman > 5.1                   |
| MySQL               | >= 5.7    | Minimum 5.7, note that version 5.6 does not have JSON fields and will report an error |
| Layui               | >= 2.10   | Secondary development version, cannot be directly replaced with the official website, but a map file is provided for easy DEBUG |
| layui-form-design   | >= 1.0    | Form designer, based on Sortable, specially developed for the SAPHP framework |
| Admin Theme         | >= 1.x    | Specially developed for this framework, encapsulates many functions, and supports multiple menu layouts |

### Software Features

- [x] `User Management` Users are system operators, this function mainly completes system user configuration.
- [x] `Company Management` Set common company information, front-end tag calls.
- [x] `Department Management` Configure the system's organizational structure (departments, groups), with a tree structure display that supports data permissions.
- [x] `Post Management` Configure the positions held by system users.
- [x] `Menu Management` Configure system menus, operation permissions, buttons, columns, and other permission identifiers.
- [x] `Role Management` Role menu permission allocation, set role data scope permissions according to the organization.
- [x] `Plugin Management` You can develop and customize your own plugins, and you can install and upgrade community plugins!!!
- [x] `Data Dictionary` Maintain some relatively fixed data that is often used in the system.
- [x] `Operation Log` User background operation log, global exception, SQL injection and other records.

### Software Advantages

- **Out of the box** Quick installation in minutes, you can start development after installation without complicated configuration.
- **Exquisite style** Develop an independent and exquisite Ant Design style for the Layui2.x management end.
- **Convenient and fast** No VUE framework, no compilation, based on native jQuery and encapsulated with a unified entrance.
- **Menu access** Interface-based menu access, applications can be easily integrated into any menu module without background configuration.
- **Form building** A visual form designer developed based on Layui2.x, which can customize form controls and greatly improve development efficiency.
- **Code generation** Easy one-click CURD, automatic code generation, automatic form generation, automatic interface generation, automatic menu generation, automatic permission generation.
- **Plugin development** Supports custom plugin development, you can customize your own plugins, and supports one-click packaging/upgrading/testing.
- **Powerful performance** The underlying WebMan-PHPCli resident memory mode has more than 10 times the performance of TP/Laravel.

### Installation and Use

1. First, clone this framework directly to your local machine, or download it directly.
```
 * Please use Pagoda Panel or other PHP integrated environment
 * Install Apache or NGINX server
 * Install PHP, version >= 8.1
 * Install PHP extensions: fileinfo, opcache, redis, imagemagick, exif
 * Note: In a Windows environment with PHP 8.1, you need to download the redis DLL extension from https://pecl.php.net/package/redis/5.3.7/windows
 * In the development environment, disable the PHP functions: exec, putenv, proc_open, proc_get_status, pcntl_signal [if they exist]
 * In a Linux environment, please disable the functions: shell_exec, pcntl_signal, pcntl_fork, pcntl_wait, pcntl_alarm, exec!
```
<font color="#dd0000">2. Start the development service in a Windows environment</font>
```
Execute Windows.bat for complete development. By default, it will monitor the PHP and html changes in the app, config, and plugin directories for hot reloading.
```
3. Start the development service in a Linux environment
```
Execute command: php start.php start        # Start development service
Execute command: php start.php stop         # Stop development service
Execute command: php start.php restart      # Restart development service
Daemon process: php start.php start -d     # Start daemon process, generally for production environment/files cannot be automatically reloaded after modification

Note: Currently, by default, only the files in the app and config folders will be automatically restarted after modification. For a global monitoring solution, please refer to the development documentation.
```
4. Open your browser, enter the URL, and access the project
```
http://localhost:8787/index              # Access the project to perform installation
```
5. After the installation is complete, access the backend URL to log in to the system
```
http://localhost:8787/manage        # Log in to the backend/The backend address can be modified in the production environment
```

### FAQ

1. After starting the development service, accessing the project reports "Server internal error"
```
Please check whether the PHP extensions fileinfo, opcache, redis, imagemagick, exif are installed. Generally, this error is caused by the PHP extension not being installed, or the Redis server not being started after installation.
```
2. After starting the development service, accessing the project reports "404 Not Found"
```
Please check whether the Apache or NGINX server is installed. Generally, this error is caused by the server not being installed or not started.
```
3. When starting the server, it reports: PHP Fatal error: ....
```
First, execute the command in the CMD terminal or Linux terminal: php -v to view the *default PHP version*. If the version is lower than 8.0, please upgrade the PHP version.<br/>
Then use the command: php -m to view the *installed PHP extensions*. If fileinfo, opcache, redis, imagemagick, exif are not installed, please install them.<br/>
It must be noted that the swiftadmin framework runs on the webman core, and when it runs, it calls the default PHP environment variable version of the current operating system by default.<br/>
If it is a Windows environment and PHP 7.3 was installed before, you need to modify the system environment variables to execute after installing PHP 8.
```
4. Why is the minimum requirement PHP 8.1 or above?
```
The swiftadmin framework is based on workerman > 5.1 + webman v2.1, so the minimum requirement is PHP 8.1 or above. It should be noted that the v2 version of the current framework is not compatible with the v1 version.
In a Windows system, if the Pagoda panel does not have the redis component for PHP 8.1, please go to http://pecl.php.net/package/redis/5.3.7/windows to download and enable it in php.ini.
```
5. Why are there fewer extension packages in vendor after upgrading?
```angular2html
1. Due to the framework upgrade, there are fewer extension packages in vendor, but it will not affect the system operation.<br/>
2. If your project needs some conventional tool extension packages, you can install them yourself using composer.
3. The framework installs some commonly used extension packages by default, such as payment/dumper/QR code/pinyin library, to make it convenient for you to use them directly.
```


### ✔️ Special Thanks

Thanks to the following projects, in no particular order

jQuery：http://jquery.com

Layui: https://www.layuion.com

ThinkPHP：http://www.thinkphp.cn

WebMan：http://www.workerman.net

Jetbrains：https://www.jetbrains.com/

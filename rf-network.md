# RF Network Configuration

## Node Network Overview

### Pavillion Node (192.168.1.198)
**Location**: D:\xampp\htdocs\richardfrancis.ai\scripts

#### Ethernet Adapter
- **Name**: Ethernet
- **Status**: Media disconnected
- **DNS Suffix**: None

#### Wireless LAN Adapters
- **Local Area Connection* 1**: Media disconnected
- **Local Area Connection* 2**: Media disconnected

#### WiFi (Active)
- **Name**: WiFi
- **Status**: Connected
- **DNS Suffix**: home
- **IPv6 Address**: fe80::70fa:2671:b0fa:509f%12
- **IPv4 Address**: 192.168.1.198
- **Subnet Mask**: 255.255.255.0
- **Default Gateway**: 192.168.1.254

---

### ZBook Node (192.168.1.200)
**Location**: C:\Users\user\ipynb

#### Ethernet Adapter
- **Name**: Ethernet
- **Status**: Media disconnected

#### Wireless LAN Adapters
- **Local Area Connection* 1**: Media disconnected
- **Local Area Connection* 10**: Media disconnected
- **Local Area Connection* 11**: Media disconnected

#### VMware Network Adapters
- **VMnet1**: 192.168.220.1 (IPv6: fe80::e0e:f435:bfc0:96c1%13)
- **VMnet8**: 192.168.60.1 (IPv6: fe80::ca9a:ed8:a4f2:e9b5%11)

#### WiFi (Active)
- **Name**: WiFi
- **Status**: Connected
- **DNS Suffix**: home
- **IPv6 Address**: fe80::31eb:ae5d:3bbb:b06d%18
- **IPv4 Address**: 192.168.1.200
- **Subnet Mask**: 255.255.255.0
- **Default Gateway**: 192.168.1.254

#### Bluetooth Network Connection
- **Status**: Media disconnected

---

### Tower Node (192.168.1.133)
**Location**: C:\Users\user

#### Ethernet Adapter
- **Name**: Ethernet
- **Status**: Media disconnected

#### Wireless LAN Adapters
- **Local Area Connection* 13**: Media disconnected
- **Local Area Connection* 14**: Media disconnected

#### WiFi 3 (Active)
- **Name**: WiFi 3
- **Status**: Connected
- **DNS Suffix**: home
- **IPv6 Address**: fe80::4846:4257:27ab:1142%18
- **IPv4 Address**: 192.168.1.133
- **Subnet Mask**: 255.255.255.0
- **Default Gateway**: 192.168.1.254

---

## Network Summary
- **Active Nodes**: 3
- **Network Range**: 192.168.1.0/24
- **Gateway/Router**: 192.168.1.254
- **Node IPs**:
  - Pavillion: 192.168.1.198
  - ZBook: 192.168.1.200
  - Tower: 192.168.1.133

---

# Data Sharing Methods Across RF Network

## Method 1: XAMPP Web Sharing (Recommended)
**Summary**: Use existing XAMPP installations for instant web-based file sharing
**Difficulty**: Easy | **Admin Required**: No

### Step-by-Step Instructions:
1. **Copy files to XAMPP htdocs:**
   ```cmd
   copy C:\Users\user\MyPython\* C:\xampp\htdocs\MyPython\
   ```

2. **Start XAMPP Apache on each node:**
   - Open XAMPP Control Panel
   - Click "Start" next to Apache

3. **Access from any node:**
   - Pavillion files: `http://192.168.1.198/MyPython/`
   - ZBook files: `http://192.168.1.200/MyPython/`
   - Tower files: `http://192.168.1.133/MyPython/`

**Pros**: No admin rights needed, works immediately, web-based access
**Cons**: Files must be copied to htdocs

---

## Method 2: Python HTTP Server
**Summary**: Quick temporary file server using Python
**Difficulty**: Easy | **Admin Required**: No

### Step-by-Step Instructions:
1. **Navigate to folder:**
   ```cmd
   cd C:\Users\user\MyPython
   ```

2. **Start Python server:**
   ```cmd
   python -m http.server 8000
   ```

3. **Access from other nodes:**
   - `http://192.168.1.133:8000` (if running on Tower)
   - `http://192.168.1.198:8000` (if running on Pavillion)
   - `http://192.168.1.200:8000` (if running on ZBook)

**Pros**: Instant setup, serves files directly from source
**Cons**: Temporary, command window must stay open

---

## Method 3: Windows File Sharing (GUI)
**Summary**: Traditional Windows network sharing
**Difficulty**: Medium | **Admin Required**: Sometimes

### Step-by-Step Instructions:
1. **Right-click folder** (e.g., MyPython)
2. **Select Properties**
3. **Go to Sharing tab**
4. **Click "Advanced Sharing"**
5. **Check "Share this folder"**
6. **Set share name** (e.g., "MyPython")
7. **Click "Permissions"** → Add "Everyone" → Full Control
8. **Click OK**

### Access from other nodes:
- `\\192.168.1.198\MyPython`
- `\\192.168.1.200\MyPython`
- `\\192.168.1.133\MyPython`

**Pros**: Native Windows integration, persistent
**Cons**: May require admin rights, firewall configuration

---

## Method 4: XAMPP MySQL Database Sharing
**Summary**: Share structured data via MySQL across all XAMPP instances
**Difficulty**: Medium | **Admin Required**: No

### Step-by-Step Instructions:
1. **Configure MySQL for network access:**
   - Open XAMPP phpMyAdmin: `http://localhost/phpmyadmin`
   - Go to User Accounts → Add user account
   - Username: `netuser`, Host: `192.168.1.%`
   - Grant all privileges

2. **Edit MySQL config** (optional for external access):
   - File: `C:\xampp\mysql\bin\my.ini`
   - Find `bind-address = 127.0.0.1`
   - Change to `bind-address = 0.0.0.0`
   - Restart MySQL in XAMPP

3. **Connect from other nodes:**
   ```php
   $pdo = new PDO('mysql:host=192.168.1.198;dbname=shared_db', 'netuser', 'password');
   ```

**Pros**: Structured data sharing, real-time sync
**Cons**: Requires database knowledge

---

## Method 5: Enhanced PHP File Manager
**Summary**: Secure web-based file browser with download capability
**Difficulty**: Easy | **Admin Required**: No

### Step-by-Step Instructions:
1. **Create file manager** (`C:\xampp\htdocs\files.php`):
   ```php
   <?php
   $dir = './'; // Directory to list files from (relative to the script)
   $files = scandir($dir);
   
   echo '<h1>File Manager</h1>';
   echo '<ul>';
   foreach ($files as $file) {
       if ($file != '.' && $file != '..') {
           echo '<li><a href="?file=' . urlencode($file) . '">' . htmlspecialchars($file) . '</a></li>';
       }
   }
   echo '</ul>';
   
   if (isset($_GET['file']) && in_array($_GET['file'], $files)) {
       header('Content-Type: application/octet-stream');
       header('Content-Disposition: attachment; filename="' . basename($_GET['file']) . '"');
       readfile($dir . $_GET['file']);
   }
   ?>
   ```

2. **Copy files to htdocs first:**
   ```cmd
   copy C:\Users\user\MyPython\* C:\xampp\htdocs\
   ```

3. **Access file manager:**
   - `http://192.168.1.133/files.php`
   - `http://192.168.1.198/files.php`
   - `http://192.168.1.200/files.php`

**Security Features**: URL encoding, HTML escaping, file validation
**Pros**: Secure file browser, proper download headers, clean HTML
**Cons**: Files must be in htdocs directory

---

## Method 6: Network Drive Mapping
**Summary**: Map shared folders as drive letters
**Difficulty**: Easy | **Admin Required**: No

### Step-by-Step Instructions:
1. **First setup sharing** (use Method 3)
2. **Map network drive:**
   ```cmd
   net use Z: \\192.168.1.198\MyPython
   net use Y: \\192.168.1.200\MyPython
   net use X: \\192.168.1.133\MyPython
   ```

3. **Access via Windows Explorer:**
   - Drive Z:, Y:, X: will appear as local drives

**Pros**: Appears as local drive, persistent
**Cons**: Requires initial file sharing setup

---

## Quick Reference

| Method | Difficulty | Admin Required | Best For |
|--------|------------|----------------|----------|
| XAMPP Web | Easy | No | General file sharing |
| Python HTTP | Easy | No | Quick temporary access |
| Windows Share | Medium | Sometimes | Persistent file access |
| MySQL Database | Medium | No | Structured data |
| PHP File Manager | Easy | No | Custom web interface |
| Network Drives | Easy | No | Drive-like access |

**Recommended Setup**: Start with XAMPP Web Sharing (Method 1) for immediate results, then add Windows File Sharing (Method 3) for persistent access.
## 怎样编译

OS: `Ubuntu 22.04.5 LTS`

```bash
# 安装依赖
sudo add-apt-repository ppa:npalix/coccinelle
sudo apt update
sudo apt install build-essential clang flex g++ gawk gcc-multilib gettext \
  git libncurses5-dev libssl-dev python3-distutils rsync unzip zlib1g-dev \
  coccinelle

# 代码克隆
git clone https://github.com/David-Croose/openrax3000q
cd openrax3000q

# 下载和安装openwrt、本仓库自有代码
wget https://github.com/David-Croose/openrax3000q/releases/download/v1.0.0/dl.tar.bz2
wget https://github.com/David-Croose/openrax3000q/releases/download/v1.0.0/feeds_orig.tar.bz2
tar -xf feeds_orig.tar.bz2
tar -xf dl.tar.bz2

./scripts/feeds update -a
./scripts/feeds install -a
./prepare.sh

cp .config_rax3000q .config

# 配置（可选）
make menuconfig

make -j16 download
make -j
```

## 怎样升级

```
1. 网线插板子LAN口，电脑设定固定IP：192.168.1.x
2. 顶针顶住RESET键开机等待大约10秒（可以开着ping 192.168.1.1看通了就可以放开了）
3. 浏览器进入192.168.1.1上传固件，升级完成板子重启就完成了（记得电脑设回DHCP）
```

## 欢迎光临我的小店

```
https://item.taobao.com/item.htm?abbucket=8&id=1034826029350&mi_id=0000XnS3ugVKtQFJpLYaypGDrvxcskG77g-WXAa9CnzbFOk&ns=1&priceTId=215046a117783828729697782e1228&spm=a21n57.1.hoverItem.8&utparam=%7B%22aplus_abtest%22%3A%22b336d2fab7c74a39d1b09c341b614dc5%22%7D&xxc=taobaoSearch
```

<img width="500" height="311" alt="image" src="https://github.com/user-attachments/assets/e1c5a85e-544b-43da-b6e7-d44d2fe33cc1" />



parted -s /dev/nvme0n1 mklabel gpt &&
parted -s /dev/nvme0n1 mkpart ESP fat32 1MiB 513MiB &&
parted -s /dev/nvme0n1 set 1 boot on &&
parted -s /dev/nvme0n1 mkpart primary ext4 513MiB 33.5GiB &&
parted -s /dev/nvme0n1 mkpart primary ext4 33.5GiB 129.5GiB &&
mkfs.fat -F32 /dev/nvme0n1p1 &&
mkfs.ext4 /dev/nvme0n1p2 &&
mkfs.ext4 /dev/nvme0n1p3 &&
mount /dev/nvme0n1p2 /mnt &&
mkdir -p /mnt/boot/efi &&
mount /dev/nvme0n1p1 /mnt/boot/efi &&
mkdir -p /mnt/home &&
mount /dev/nvme0n1p3 /mnt/home &&
mount -o loop /home/liveuser/Downloads/EndeavourOS_Mercury-Neo-2025.03.19.iso /mnt/iso

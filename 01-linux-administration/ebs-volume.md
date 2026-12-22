# Add an EBS volume to an EC2 instance and keep it mounted after reboot

1. In the EC2 console, create a gp3 volume in the **same Availability Zone** as the instance and attach it.
2. On the instance:

```bash
lsblk                              # the new disk shows with no mount point (e.g. xvdf or nvme1n1)
sudo fdisk /dev/xvdf               # n (new), p (primary), defaults, w (write)
sudo mkfs.ext4 /dev/xvdf1
sudo mkdir -p /mnt/data
sudo mount /dev/xvdf1 /mnt/data
df -h | grep /mnt/data
```

3. Make it permanent with the UUID (device names can change between boots):

```bash
sudo blkid /dev/xvdf1                                  # copy the UUID
echo 'UUID=<uuid> /mnt/data ext4 defaults,nofail 0 2' | sudo tee -a /etc/fstab
sudo mount -a                                          # no output = the fstab line is valid
sudo reboot
df -h | grep /mnt/data                                 # still mounted
```

4. Let the normal user write to it: `sudo chown -R ubuntu:ubuntu /mnt/data`.

Lessons: test `/etc/fstab` with `mount -a` before rebooting (a bad line can stop the boot), and use `nofail` so a missing volume does not block startup.

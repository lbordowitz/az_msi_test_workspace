Go into the VM-Setup folder and add a `terraform.tfvars` file, it should look like this:

```tf
location = "centralus"
ssh_pub_key_path = "~/.ssh/id_rsa.pub"
```

Run the following:

```bash
$ az login
$ export ARM_SUBSCRIPTION_ID="xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
```

Replace the subscription with your subscription id.

Once those are set, you can initialize and apply the OpenTofu workspace:

```bash
$ tofu init
$ tofu apply
```

You should now have a VM; you'll receive an output with an scp and ssh command. Run them, still within the VM-Setup folder:

```bash
$ scp ../On-VM/main.tf azureadmin@xxx.xxx.xxx.xxx
$ ssh azureadmin@xxx.xxx.xxx.xxx
```

Note: use of tenv here does not imply endorsement. We want to compare functionality in different versions.

```bash
$ sudo snap install tenv
$ export PATH=$(tenv update-path)
$ export TENV_AUTO_INSTALL=true
$ tenv opentofu use 1.11.2
$ tofu init
$ tofu apply
```

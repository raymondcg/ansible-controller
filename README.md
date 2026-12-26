# ansible-controller

This project is a basic image to run ansible plays. It's re-usable so it's assumed you have a different project with the plays, configuration, and any other details managed there.

Local build and run work with **Podman** or **Docker** (same flags and mounts). Examples below show Podman first.

## Build

```bash
podman build -t necrobraska/ansible-controller .
# or: docker build -t necrobraska/ansible-controller .
```

## Usage

Password auth only: pass `--ask-pass` (or `-k`) and allocate a TTY (`-it`). Do not mount a host `.ssh` directory. `sshpass` and the OpenSSH client are installed in the image for Ansible password SSH.

* Volumes for plays and configuration. Replace `$ARGS` with any arguments

```bash
podman run --rm -it -v $PWD/plays:/ansible/playbook -v $PWD/config:/etc/ansible --name ansible-controller necrobraska/ansible-controller $ARGS
# or: docker run --rm -it -v $PWD/plays:/ansible/playbook -v $PWD/config:/etc/ansible --name ansible-controller necrobraska/ansible-controller $ARGS
```

* Example

```bash
podman run --rm -it -v $PWD/plays:/ansible/playbook -v $PWD/config:/etc/ansible --name ansible-controller necrobraska/ansible-controller ansible-playbook --ask-pass helloworld.yml
# or: docker run --rm -it -v $PWD/plays:/ansible/playbook -v $PWD/config:/etc/ansible --name ansible-controller necrobraska/ansible-controller ansible-playbook --ask-pass helloworld.yml
```

# ansible-controller

This project is a basic image to run ansible plays. It's re-usable so it's assumed you have a different project with the plays, configuration, and any other details managed there.

Local build and run work with **Podman** or **Docker** (same flags and mounts). Examples below show Podman first.

## Build

```bash
podman build -t necrobraska/ansible-controller .
# or: docker build -t necrobraska/ansible-controller .
```

## Usage

Password auth is preferred: pass `--ask-pass` (or `-k`) and allocate a TTY (`-it`). No host `.ssh` mount is required. `sshpass` is installed in the image for Ansible password SSH.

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

Optional: mount a host `.ssh` directory at `/tmp/.ssh` if you need key-based SSH; the entrypoint copies it to `/root/.ssh` when present.

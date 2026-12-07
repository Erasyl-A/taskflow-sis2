#!/bin/bash
set -e
cd "$(dirname "$0")"
ansible-playbook playbooks/sis6.yml -K

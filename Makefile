ANSIBLE_PLAYBOOK := $(HOME)/.local/ansible-venv/bin/ansible-playbook
INVENTORY := inventory/local/
_TAGS := $(if $(TAGS),--tags $(TAGS))

.PHONY: install thinkpad helios mimir k501 check lint

install:
	@echo "Usage: make <thinkpad|helios|mimir|k501>" && exit 1

thinkpad:
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) playbooks/thinkpad.yml $(_TAGS)

helios:
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) playbooks/helios.yml $(_TAGS)

mimir:
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) playbooks/mimir.yml $(_TAGS)

k501:
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) playbooks/k501.yml $(_TAGS)

check:
	@test -n "$(PLAYBOOK)" || { echo "Usage: make check PLAYBOOK=playbooks/<thinkpad.yml|helios.yml|mimir.yml|k501.yml>"; exit 1; }
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(PLAYBOOK) --check --diff $(_TAGS)

lint:
	@test -n "$(PLAYBOOK)" || { echo "Usage: make check PLAYBOOK=<thinkpad.yml|helios.yml|mimir.yml|k501.yml>"; exit 1; }
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(PLAYBOOK) --syntax-check $(_TAGS)

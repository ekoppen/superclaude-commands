# Dotfiles Integration Setup

## Voor gebruik in een dotfiles repository:

### 1. In je dotfiles repo:
```bash
# Voeg SuperClaude commands toe
mkdir -p claude/commands
cp /path/to/superclaud-commands/commands/* claude/commands/

# In je dotfiles install script:
ln -sf "$PWD/claude/commands" ~/.claude/commands
```

### 2. Stow setup (als je GNU stow gebruikt):
```bash
# Directory structure:
# dotfiles/
# └── claude/
#     └── .claude/
#         └── commands/
#             └── cloudbox.md

stow claude
```

### 3. Ansible/automation setup:
```yaml
- name: Install SuperClaude commands
  copy:
    src: "{{ playbook_dir }}/files/claude/commands/"
    dest: "{{ ansible_env.HOME }}/.claude/commands/"
    mode: '0644'
```
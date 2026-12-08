ctx() { kubectl config current-context 2>/dev/null; }
PS1='[$(ctx)] \w\$ '

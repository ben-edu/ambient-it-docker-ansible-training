from pathlib import Path
import yaml, subprocess, re
root = Path(__file__).parent
for p in root.glob('*.sh'):
    subprocess.run(['bash','-n',str(p)],check=True)
c=yaml.safe_load((root/'compose.yaml').read_text()); inv=yaml.safe_load((root/'inventory.yml').read_text()); p=yaml.safe_load((root/'smoke.yml').read_text())
assert c['name']=='soriaansibleprobe'
assert set(c['services'])=={'proxy','web1','web2'}
assert c['networks']['lab']['driver']=='bridge'
ports={}
for host, service in c['services'].items():
    assert service['hostname']==host and service['networks']==['lab']
    assert service.get('privileged',False) is False and 'network_mode' not in service
    assert len(service['volumes'])==1 and service['volumes'][0]['read_only']
    assert service['volumes'][0]['source']=='./.state/id_ed25519.pub'
    assert all(port.startswith('127.0.0.1:') for port in service['ports'])
    ports[host]=int(next(port.split(':')[1] for port in service['ports'] if port.endswith(':22')))
lab=inv['all']['children']['lab']; targets={h:v['ansible_port'] for g in lab['children'].values() for h,v in g['hosts'].items()}
assert ports==targets=={'proxy':22211,'web1':22212,'web2':22213}
ini={h:int(port) for h,port in re.findall(r'^(\w+) ansible_port=(\d+)$',(root/'inventory.ini').read_text(),re.M)}
assert ini==targets and lab['vars']['ansible_host']=='127.0.0.1'
assert [play['hosts'] for play in p]==['lab','web','proxies']
assert [play.get('become',False) for play in p]==[False,True,True]
assert p[0]['tasks'][-1]['ansible.builtin.assert']['that']=='not second_pass.changed'
ssh=(root/'sshd_config').read_text()
assert 'PasswordAuthentication no' in ssh and 'PermitRootLogin no' in ssh and 'AllowUsers lab' in ssh
script=(root/'run.sh').read_text()
assert 'StrictHostKeyChecking yes' in script and 'ssh-keyscan' not in script
assert 'docker_local build' in script and 'compose down' in script
assert 'docker.sock' not in (root/'compose.yaml').read_text()
assert 'web1 web1:80' in (root/'haproxy.cfg').read_text() and 'web2 web2:80' in (root/'haproxy.cfg').read_text()
print('STATIC_CHECKS_OK: syntaxe shell, YAML, contrat ports/inventaires, isolation Compose, SSH, playbook et HAProxy. Aucun Docker ni Ansible execute.')

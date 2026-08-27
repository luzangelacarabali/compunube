apt_update 'update'

package 'apache2' do
  action :install
end

cookbook_file '/var/www/html/index.html' do
  source 'index.html'
  owner 'root'
  group 'root'
  mode '0644'
end

service 'apache2' do
  action [:enable, :start]
end

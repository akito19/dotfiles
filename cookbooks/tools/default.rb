case node[:platform]
when 'ubuntu'
  package 'build-essential'
  package 'peco'
when 'arch'
  include_cookbook 'yaourt'
  yaourt 'peco'
else
  package 'peco'
  package 'ghq'
  package 'lazygit'
  package 'git-delta'
end

ln '.peco'
package 'ripgrep'

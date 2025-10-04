class motd($studentname = 'Student') {
  file { 'motd-file':
    ensure  => file,
    path    => $facts['os']['family'] ? {
      'windows' => "D:/------------------------------/SEM 7/DEVOPS/PuppetDemo/motd.txt",
      default   => "/tmp/motd.txt",
    },
    content => epp("D:/------------------------------/SEM 7/DEVOPS/PuppetDemo/motd.epp", { 'studentname' => $studentname }),
  }
}

class { 'motd': studentname => 'Sahil' }


#export p1="/c/Users/admin/Documents/ws-java/alexa-testing/alexa-avs-sample-app-raspberry-pi/samples/javaclient"
. ~/bin/commands.sh
. ~/bin/bookmarks.sh
export PYCHARM_JDK=~/Dev/PyCharm/jre32
export PATH=$PATH:~/bin
export PATH=$PATH:~/bin/msys/1.0/bin
export PATH=$PATH:~/bin/mingw32/bin
export PATH=$PATH:~/bin/bin
#export PATH=$PATH:~/bin/vim74
export PATH=$PATH:~/bin/vim82
#export PATH=$PATH:~/bin/vim80/vim80
#export PATH=$PATH:~/bin/python37
#export PATH=$PATH:~/bin/python37/Scripts
#export PATH=$PATH:~/bin/python27
#export PATH=$PATH:~/bin/python27/Scripts
#export PATH=$PATH:/c/Users/admin/bin/python37/Lib/site-packages/PyQt5
#export PATH=$PATH:/c/Users/admin/bin/python37/Lib/site-packages/pyqt5_tools
#export PATH=$PATH:/c/Users/admin/bin/python37/Scripts
#export CLOUDSDK_PYTHON=/c/Users/admin/bin/python27/python
export PATH=$PATH:~/bin/nodejs
export PATH=$PATH:~/bin/maven/bin
export PATH=$PATH:~/bin/OpenSSL-Win32
export PATH=$PATH:~/bin/Far
export PATH=$PATH:/c/Users/admin/Dev/emacs/bin
#export PATH=$PATH:~/AppData/Local/Arduino15/packages/arduino/tools/avr-gcc/4.8.1-arduino5/bin
export PATH=$PATH:/c/Users/admin/bin/arduino/hardware/tools/avr/bin
export PATH=$PATH:~/Dev/qemu
#export PATH=$PATH:~/Dev/Vagrant/embedded/bin
export PATH=$PATH:'/c/Program Files/7-Zip'
#export PATH=$PATH:/c/Users/admin/bin/avr-gcc
export PATH=$PATH:/c/Users/admin/Dev/cmake-3.8.0/cmake-3.8.0-win32-x86/bin
#C:\Program Files\Java\jdk1.8.0_111
#/c/Program Files/AdoptOpenJDK/jdk-11.0.11.9-hotspot/bin/java
export PATH=$PATH:$JAVA_HOME/bin
export PATH=$PATH:/c/Users/admin/bin/Ruby24/bin
export PATH=$PATH:/c/wamp/bin/php/php5.6.31
export PATH=$PATH:/c/wamp/bin/mysql/mysql5.7.19/bin
export PATH=$PATH:'/c/Program Files/VideoLAN/VLC'
export PATH=$PATH:/c/Users/admin/bin/pypy2-v6.0.0-win32
export PATH=$PATH:/c/Users/admin/Dev/phantomjs-2.1.1-windows/bin
export PATH=$PATH:/c/Users/admin/Dev/NexusImage1.1.3/NexusImage
export PATH=$PATH:/c/Users/admin/Dev/vifm/vifm-w32-0.9.1-binary
export PATH=$PATH:/c/Users/admin/Dev/SumatraPDF-3.2
export PATH=$PATH:/c/PalmOSCygwin/bin
export PATH=$PATH:/c/Users/admin/bin/go/bin
export PATH=$PATH:/c/Users/admin/Dev/Inkscape/inkscape/bin
export PATH=$PATH:/usr/local/bin
alias ap='echo $PWD >> ~/.path'
alias cll='clear; ls -al'
alias gcl='git clone https://bmessaoud:lccv1at2401@bitbucket.org/geothentic/orca_3_4.git'
alias e='exit'
alias fg='find . | grep -i '
#alias vg='vim $(find . | grep -i $1)'
alias gf='git fetch && git pull'  
alias gl='git log --pretty=oneline -7' 
alias gcm='git commit -m '  
alias gl1='git log --pretty=format:"%h - %an, %ar : %s"'
alias gl2='git log --oneline' 
alias gl3='git log --pretty=oneline -3' 
alias hg='history | grep '
alias l='ls'
alias ll='ls -al'
alias lg='cll | grep -i '
alias lsd='ls -ld -- */'
alias mci='mvn clean install'
alias mi='mvn install'
alias mex='mvn exec:exec'
alias mm='mingw-get'
alias mn='ssh bmessaoud@10.240.47.201'
alias np='sn'
alias p1='cd $p1'
alias p2='cd $p2'
alias p3='cd $p3'
alias pr='ssh bmessaoud@10.240.47.200'
alias pi='ssh pi@retropie'
alias pk='powershell kill -n '
alias tsh='ssh u0_a3117@192.168.2.59 -p 8022'
alias pm='pomodoro'
alias wm='vlc https://www.youtube.com/watch?v=5qap5aO4i9A &'
set -o vi

[ -f ~/.fzf.bash ] && source ~/.fzf.bash

alias cpt='export PATH="/c/Users/admin/bin:/mingw32/bin:/usr/local/bin:/usr/bin:/bin:/cmd:/c/Program Files/ConEmu/ConEmu/Scripts:/c/Program Files/ConEmu:/c/Program Files/ConEmu/ConEmu:/c/Program Files/Common\ Files/Oracle/Java/javapath:/c/Users/admin/Dev/qt-designer/Lib/site-packages/PyQt5:/c/ProgramData/Oracle/Java/javapath:/c/Windows/system32:/c/Windows:/c/Windows/System32/Wbem:/c/Windows/System32/WindowsPowerShell/v1.0:/cmd:/c/Users/admin/bin/nodejs:/c/Users/admin/Dev/Vagrant/bin:/c/Users/admin/.dnx/bin:/c/Program\ Files/Microsoft:/c/Users/admin/bin:/c/Users/admin/Dev/sbcl:/c/Users/admin/Dev/sbcl:/c/Users/admin/bin/go/bin:/c/Users/admin/bin/python37:/c/Users/admin/bin/bin:/c/Users/admin/bin/Ruby24/bin:/c/Users/admin/AppData/Roaming/npm:/c/Users/admin/Dev/cloud-sdk/google-cloud-sdk/bin:/c/Users/admin/Dev/vstudiocode/bin:/c/Users/admin/go/bin:/usr/bin/vendor_perl:/usr/bin/core_perl:/c/Users/admin/bin:/c/Users/admin/bin/msys/1.0/bin:/c/Users/admin/bin/mingw32/bin:/c/Users/admin/bin/bin:/c/Users/admin/bin/vim82:/c/Users/admin/bin/nodejs:/c/Users/admin/bin/maven/bin:/c/Users/admin/bin/OpenSSL-Win32:/c/Users/admin/bin/Far:/c/Users/admin/Dev/emacs/bin:/c/Users/admin/bin/arduino/hardware/tools/avr/bin:/c/Users/admin/Dev/qemu:/c/Program\ Files/7-Zip:/c/Users/admin/Dev/cmake-3.8.0/cmake-3.8.0-win32-x86/bin:C:\Program Files\Java\jdk1.8.0_111/bin:/c/Users/admin/bin/Ruby24/bin:/c/wamp/bin/php/php5.6.31:/c/wamp/bin/mysql/mysql5.7.19/bin:/c/Program\ Files/VideoLAN/VLC:/c/Users/admin/bin/pypy2-v6.0.0-win32:/c/Users/admin/Dev/phantomjs-2.1.1-windows/bin:/c/Users/admin/Dev/NexusImage1.1.3/NexusImage:/c/Users/admin/Dev/vifm/vifm-w32-0.9.1-binary:/c/Users/admin/Dev/SumatraPDF-3.2:/c/PalmOSCygwin/bin:/c/Users/admin/bin/go/bin:/c/Users/admin/bin/fzf-0.21.1/bin"'



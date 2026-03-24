#~/bin/sh

function dico() {
 curl dict://dict.org/d:$1
 echo "\n  -- traduction francais"
 curl dict://dict.or/d:$1:fd-eng-fra
} 

function ap() {
  echo $PWD >> ~/.path; bm list
}

function kcei() {
 kc exec -it $1 -- /bin/sh
}

function ecfc() {
##---- github.com/pindexis/qfc

  tmp_file=$(mktemp -t qfc.XXXXXXX)
  </dev/tty cfc --search="$word" --stdout="$tmp_file"
  result=$(<$tmp_file)
  rm -f $tmp_file
  cd $result
}

function cf() {
  cd $(bm | awk '{print $3}' | fzf --height 40% --layout reverse --border)
}


function bmg() {
  bm $(b $1 | awk '{print $1}')
}

function sw() {

A=$1

PROFILE=""
NAMESPACE=""
CLUSTER=""
EKSFORCELOGIN=0

if [ -z "$A" ]; then
   echo "minikube"
fi

if [ "$A" = "dds" ]; then
   echo "connecting to dds  ..."
   PROFILE="6611-dev"
   NAMESPACE="6611-nonprod-dev-tu"
   CLUSTER="1100-npr-eks-multi-tenant"
fi

expiration=`aws configure get aws_expiration -- profile $PROFILE`
timestamp=`date -u '+%Y-%m-%dT%T.000Z`

echo "expiration="${expiration}

if [[ "$expiration" < "$timestamp" ]]; then
    echo "token expired"
    ppw 
    aws-azure-login -m gui --no-disale-extensions --profile $PROFILE --no-prompt
    nppw
fi

aws eks --region $AWS_REGION update-kubeconfig --name $CLUSTER --profile $PROFILE
kubectl confi set-context --current --namesapce=$NAMESPACE

}

function ld() {

#  . ~/bin/bookmarks.sh
#  . ~/bin/commands.sh
  . ~/.bashrc

}

function cl() {
 clear

}

function cn() {

 A=$1
 if [ -z "$A" ]; then
    echo "adb connect 10.10.250.236"	
    adb connect 10.10.250.236	
 else
    echo "adb connect 10.10.250.""$A"	
    adb connect 10.10.250."$A"	
 fi

}

function sn() {
echo "Sync notes ..."
bm 1
st 
git fetch && git pull
ad
git commit -m 'sync thinkpad'
git push
echo 'Sync completed ... '$(date)
echo $(date) >> ~/.last-sync
}


function gc() {
    git checkout  $((git ls-remote | grep $1) | awk -F "feature" '{print "feature"$2}')
}


function ad() {
    echo "git add -A"
    git add -A

}

function st() {
  echo "git status"
  git status 

}

function d() {

    adb devices

}

function dn() {
 A=$1

if [ -z "$A" ]; then
    echo "adb disconnect"	
    adb disconnect 
 else
    echo "adb disconnect 10.10.250.""$A"	
    adb disconnect 10.10.250."$A"	
 fi


}

function list() {
    echo " list of commands "
    echo -e "\tad   --> git add -A     "
    echo -e "\tbm   --> bookmarks command"
    echo -e "\tcl   --> clear"
    echo -e "\tcn   --> adb connect ..."
    echo -e "\td    --> adb devices    "
    echo -e "\tdn   --> adb disconnect "
    echo -e "\tgc   --> git checkout to feature branch : gc M-80"
    echo -e "\tl    --> ls -al  "
    echo -e "\tld   --> reload scripts"
    echo -e "\tlist --> lists all commands"
    echo -e "\tst   --> git status  "
    echo -e "\tsn   --> sync notes "
    echo -e "\t                    "
    echo -e "\tbashrc commands: ------------"
    cat ~/.bashrc | grep alias



}
echo "       loaded commands ..."

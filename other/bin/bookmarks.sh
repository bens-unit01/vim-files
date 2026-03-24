#!/bin/bash


function bm() {
  A=$1
  B=$2
#  echo "aaa ${A} bbb ${B} ccc"
#  cd ./Documents/
#  if [[ -z "$A" ]]; then 
#      A="list"
#  fi
  if [[ -z "$A" ]]; then 
        manage_path2.py
	cd $(cat ~/workfile)
  elif [ $1 == "list" ]; then
      manage_path

  else 
	cd $(manage_path $A)  
  fi 
  

}



echo "       loaded bookmarks ..."



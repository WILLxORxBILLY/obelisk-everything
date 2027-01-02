#!/bin/bash
# check one file unless the same content passed before
W=<scratch>/work; cd <repo>; h=$(cat $3 ${3%.py}.log 2>/dev/null | sha256sum | cut -c1-20)
[ -e $W/seen/$1-$h ] && exit 0
$W/one.sh $1 $2; r=$W/res/$1-$(echo $2 | tr / _); cat $r; grep -q ^PASS $r && touch $W/seen/$1-$h; exit 0

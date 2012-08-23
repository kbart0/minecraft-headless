#!/bin/bash
# /etc/rc.d/minecraft

. /etc/rc.conf
. /etc/rc.d/functions

#Uncomment line below if using Sun JRE
. /etc/profile

#Settings
SERVICE='minecraft_server.jar'
USERNAME="mc"
MCPATH='/mc/minecraft-beta'
INVOCATION='java -Xmx768M -Xms768M -jar minecraft_server.jar nogui'


ME=`whoami`
as_user() {
  if [ "$ME" == "$USERNAME" ] ; then
    bash -c "$1"
  else
    su -c - $USERNAME "$1"
  fi
}

mc_start() {
  stat_busy "Starting Minecraft Server"
  
  if ps ax | grep -v grep | grep -v -i SCREEN | grep $SERVICE > /dev/null
  then
    echo "$SERVICE is already running!"
  else
    echo "$SERVICE is not running... starting."
    
    cd $MCPATH
    as_user "cd $MCPATH && screen -dmS minecraft $INVOCATION"
    sleep 7
    if ps ax | grep -v grep | grep -v -i SCREEN | grep $SERVICE > /dev/null
    then
      echo "$SERVICE is now running."
    else
      echo "Could not start $SERVICE."
    fi
  fi
    
  add_daemon minecraft
  stat_done
}

mc_stop() {
  stat_busy "Stopping Minecraft Server"
  
  if ps ax | grep -v grep | grep -v -i SCREEN | grep $SERVICE > /dev/null
  then
    echo "$SERVICE is running... stopping."                
    as_user "screen -p 0 -S minecraft -X eval 'stuff \"say SERVER SHUTTING DOWN IN 10 SECONDS. Saving map...\"\015'"
    as_user "screen -p 0 -S minecraft -X eval 'stuff \"save-all\"\015'"
    sleep 10
    as_user "screen -p 0 -S minecraft -X eval 'stuff \"stop\"\015'"
    sleep 7
    if ps ax | grep -v grep | grep -v -i SCREEN | grep $SERVICE > /dev/null
    then
      echo "$SERVICE could not be shut down... still running."
    else
      echo "$SERVICE is shut down."
    fi
  else
    echo "$SERVICE was not running."
  fi
  
  rm_daemon minecraft
  stat_done
}

mc_command() {
  if [ "$1" ]
  then
    command="$1";
    if ps ax | grep -v grep | grep -v -i SCREEN | grep $SERVICE > /dev/null
    then
      echo "$SERVICE is running... executing command"
      as_user "screen -p 0 -S minecraft -X eval 'stuff \"$command\"\015'"
    fi
    else
      echo "Must specify server command"
  fi
}


#Start-Stop here
case "$1" in
  start)
    mc_start
    ;;
  stop)
    mc_stop
    ;;
  restart)
    mc_stop
    mc_start
    ;;
  status)
    if ps ax | grep -v grep | grep -v -i SCREEN | grep $SERVICE > /dev/null
    then
      echo "$SERVICE is running."
    else
      echo "$SERVICE is not running."
    fi
    ;;
  command)
    mc_command "$2"
    ;;

  *)
  echo "Usage: /etc/rc.d/minecraft {start|stop|status|restart}"
  exit 1
  ;;
esac


exit 0

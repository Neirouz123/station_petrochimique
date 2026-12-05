delay 1000
atget id myID
cprint myID
mark 1
data msg DISCOVERY myID
send msg *
loop
   receive packet
   rdata packet kind value
   if ((kind == "GAS_ALERT") || (kind == "FIRE_ALERT") || (kind == "EVENT_ALERT"))
      mark 1
      cprint packet
      delay 500
      mark 0
   else
      print packet
   end
delay 500
atget id myID
if ((myID>=4) && (myID<=6))
   set target 1
end
if ((myID>=7) && (myID<=9))
   set target 3
end
if ((myID>=10) && (myID<=12))
   set target 2
end
set previous_event_id 0
loop
   delay 100
   areadsensor readings
   if (readings == "X")
      set previous_event_id 0
      mark 0
      randb x 0 50
      if (x == 0)
         data msg INFO OK
         send msg target
      end
      delay 500
   else
      rdata readings sensor_prefix event_id event_value
      int numeric_event_id event_id
      if (numeric_event_id != previous_event_id)
         if ((numeric_event_id>=100) && (numeric_event_id<=199))
            data msg FIRE_ALERT myID event_id event_value
            send msg target
            cprint msg
         else
            if ((numeric_event_id>=16) && (numeric_event_id<=99))
               data msg GAS_ALERT myID event_id event_value
               send msg target
               cprint msg
            else
               data msg EVENT_ALERT myID event_id event_value
               send msg target
               cprint msg
            end
         end
         set previous_event_id numeric_event_id
      end
      mark 1
      delay 1000
   end
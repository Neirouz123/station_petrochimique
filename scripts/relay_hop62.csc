delay 500
atget id myID
set next_hop 0
set is_configured 0
mark 0
loop
   receive packet
   rdata packet prefix sender_id
   if (prefix == "DISCOVERY")
      if (is_configured == 0)
         set next_hop sender_id
         set is_configured 1
         mark 1
         delay 100
         data my_disc DISCOVERY myID
         send my_disc *
      end
   else
      if (is_configured == 1)
         send packet next_hop
         color 255 165 0
         delay 50
         color 0 0 255
      end
   end
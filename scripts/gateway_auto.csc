delay 500
atget id station_id
set next_hop 0
set is_configured 0
print station_id
loop
   receive packet
   rdata packet prefix sender_id
   if (prefix == "DISCOVERY")
      if (is_configured == 0)
         set next_hop sender_id
         set is_configured 1
         mark 1
         delay 200
         data my_disc DISCOVERY station_id
         send my_disc *
      end
   else
      if (is_configured == 1)
         send packet next_hop
         color 255 0 255
         delay 50
         color 255 255 0
      end
   end
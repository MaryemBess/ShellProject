main_menu()
{
x=4
while (($x!=0))
do
echo "                 W E L C O M E                      "
echo "----------------------------------------------------"
echo "1-Access point list"
echo "2-Configuration"
echo "3-Help"
echo "0-Quit"
echo "----------------------------------------------------"
echo "Enter your choice: "
read choice
case $choice in
1)
   menu_list ;;
2)
   menu_config ;;
3)
   helps ;;
0)
x=0 ;;
esac 
done
}
menu_list()
{
echo "              M E N U * L I S T                   "
echo "----------------------------------------------------"
echo "1-List"
echo "2-List sorted by signal strength"
echo "----------------------------------------------------"
echo "Enter your choice: "
read choice
case $choice in
1)
   iwlist wlp3s0 scan | grep SSID ;;
2)
   iwlist wlp3s0 scan | egrep "signal:|SSID:" | sort -u ;;

esac 

}
menu_config()
{
echo "              M E N U * C O N F I G                   "
echo "----------------------------------------------------"
echo "1-Deactivate network manager"
echo "2-Connect to a chosen wifi"
echo "----------------------------------------------------"
echo "Enter your choice: "
read choice
case $choice in
1)
   service network-manager stop ;;
2)
   connect ;;

esac 

}
helps()
{
        printf "Usage :\n -l To check wifi list \n -lsort Wifi list sorted by intensity signal \n -d to deactivate network manager \n -connect to connect to a chosen wifi \n  "
}

dia()
{
DIALOG=${DIALOG=dialog}
tmpfile=`tempfile 2>/dev/null` || tmpfile=/tmp/test$$
trap "rm -f $tmpfile" 0 1 2 5 15
$DIALOG --clear --title "Wifi Manager" \
	--menu " Choose your command:" 20 51 4 \
	 "-l" " " \
	 "-lsort" " " \
 	 "-d" " " \
	 "-h" " " \
	 "-connect" " " \
	 "*" " " 2> $tmpfile
valret=$?
choice=`cat $tmpfile`
case $valret in
 0)	 case $choice in
        -l)
          iwlist wlp3s0 scan | grep SSID 
	
        ;;
        -lsort)
        iwlist wlp3s0 scan | egrep "signal:|SSID:" | sort -u
        ;;
        -d)
        service network-manager stop
        ;;
	-h)
        printf "Usage :\n -l To check wifi list \n -lsort Wifi list sorted by intensity signal \n -d to deactivate network manager \n -connect to connect to a chosen wifi \n  "
        ;;
        -connect)
        connect
        ;;
        *)
        ;;
    esac
;;
 1) 	echo "Cancel pressed.";;
255) 	echo "Escape pressed.";;
esac
}
connect()
{
echo "Wifi name:"
read x
echo "Password:"
read y
nmcli dev wifi connect $x password $y
}

#1/isr/bin/env bash
sleep 5 &

echo "last oroccess id is $!"

ps -ef | grep  "$!" | grep -v grep

echo "$premenna"

#exit code processov
# 0-ok "vrati true, prikaz je uspesny"
#cokolvek okrem 0 (najcastejsie 1) "vrati false prikaz zlyhal"

echo "vypisocanie exit codu posledneho procesu"
echo "$?" #vysledok predosleho echa

#porovnanie ci 5=6
#ak je exit code command test 0(ak vysledok podmienky je pravdivy) spusti sa &&
#ak je exit code command test 1,2,3.....(ak vysledok podmienky je nepravdivy)
#spusti sa ||

#test 5 -eq 6 && {echo "$?"} || {echo"$?"}
test 5 -eq 6 && { #kvazi if
	echo "$?"
	echo "bol spusteni kod v sekcii&&"
} 	|| { #kvazi else
	echo"$?"
	echo "bol spusteni v sekcii ||"
}



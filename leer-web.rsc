/system script
add dont-require-permissions=no name=leer-web owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=":\
    log warning \"LEYENDO WEB\"\r\
    \n\r\
    \n:local t [/system clock get time]\r\
    \n\r\
    \n:local url (\"https://mistyrose-tapir-587129.hostingersite.com/netvulls_\
    panel/pending_LAROSITA.txt\?v=\" . \$t)\r\
    \n\r\
    \n/tool fetch url=\$url dst-path=cmd.txt mode=https http-header-field=\"Ca\
    che-Control: no-cache\"\r\
    \n\r\
    \n:delay 2\r\
    \n\r\
    \n:local cmd [/file get cmd.txt contents]\r\
    \n\r\
    \n:log warning (\"RAW CMD: \" . \$cmd)\r\
    \n\r\
    \n:if ([:len \$cmd] < 5) do={\r\
    \n    :log warning \"VACIO\"\r\
    \n    :return\r\
    \n}\r\
    \n\r\
    \n:log warning (\"CMD: \" . \$cmd)\r\
    \n\r\
    \n:local posZona [:find \$cmd \" @\"]\r\
    \n\r\
    \n:if (\$posZona = nil) do={\r\
    \n    :log warning \"FORMATO INVALIDO\"\r\
    \n    :return\r\
    \n}\r\
    \n\r\
    \n:local zona [:pick \$cmd (\$posZona + 1) [:len \$cmd]]\r\
    \n\r\
    \n:if (\$zona = \"@ELPUENTE\") do={\r\
    \n\r\
    \n    :set cmd [:pick \$cmd 0 \$posZona]\r\
    \n    :local nombre [:pick \$cmd 8 [:len \$cmd]]\r\
    \n\r\
    \n    :log warning (\"ACTIVANDO: \" . \$nombre)\r\
    \n\r\
    \n    :local encontrados [/ip firewall address-list find where comment~\$n\
    ombre]\r\
    \n\r\
    \n    :if ([:len \$encontrados] = 0) do={\r\
    \n\r\
    \n        :log warning (\"NO ENCONTRADO: \" . \$nombre)\r\
    \n\r\
    \n        /tool fetch url=(\"https://api.telegram.org/bot\".\$token.\"/sen\
    dMessage\?chat_id=\".\$chatid.\"&text=ERROR: CLIENTE NO EXISTE -> \".\$nom\
    bre) keep-result=no\r\
    \n\r\
    \n        /tool fetch url=(\"https://mistyrose-tapir-587129.hostingersite.\
    com/netvulls_panel/clear.php\?zona=ELPUENTE\") keep-result=no\r\
    \n\r\
    \n        :return\r\
    \n    }\r\
    \n\r\
    \n    :foreach i in=\$encontrados do={\r\
    \n        /ip firewall address-list set \$i disabled=yes\r\
    \n    }\r\
    \n\r\
    \n    :log warning (\"OK: \" . \$nombre)\r\
    \n\r\
    \n    /tool fetch url=(\"https://mistyrose-tapir-587129.hostingersite.com/\
    netvulls_panel/clear.php\?zona=ELPUENTE\") keep-result=no\r\
    \n}"

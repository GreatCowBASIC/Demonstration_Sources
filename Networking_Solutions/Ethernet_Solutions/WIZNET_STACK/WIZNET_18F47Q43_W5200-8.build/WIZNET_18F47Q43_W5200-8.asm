;Program compiled by GCBASIC (2026.11.19 (Windows 64 bit) : Build 1678) for Microchip MPASM/MPLAB-X Assembler using FreeBASIC 1.07.1/2026-11-21 CRC170
;Need help? 
;  Please donate to help support the operational costs of the project.  Donate via https://gcbasic.com/donate/
;  
;  See the GCBASIC forums at http://sourceforge.net/projects/gcbasic/forums,
;  Check the documentation and Help at http://gcbasic.sourceforge.net/help/,
;or, email us:
;   evanvennn at users dot sourceforge dot net
;********************************************************************************
;   Installation Dir : C:\GCstudio\gcbasic
;   Source file      : D:\GreatCowBASICGits\Demonstration_Sources.git\Networking_Solutions\Ethernet_Solutions\WIZNET_STACK\WIZNET_18F47Q43_W5200-8.gcb
;   Setting file     : C:\GCstudio\gcbasic\use.ini
;   Preserve mode    : 2
;   Assembler        : GCASM
;   Programmer       : C:\GCstudio\PICKitPlus\PICKitCommandline.exe
;   Output file      : D:\GreatCowBASICGits\Demonstration_Sources.git\Networking_Solutions\Ethernet_Solutions\WIZNET_STACK\WIZNET_18F47Q43_W5200-8.build\WIZNET_18F47Q43_W5200-8.asm
;   Float Capability : 1
;********************************************************************************

;Set up the assembler options (Chip type, clock source, other bits and pieces)
 LIST p=18F47Q43, r=DEC
 TITLE       "D:\GreatCowBASICGits\Demonstration_Sources.git\Networking_Solutions\Ethernet_Solutions\WIZNET_STACK\WIZNET_18F47Q43_W5200-8.gcb"
 SUBTITLE    "11-21-2026 09:57:07"
#include <P18F47Q43.inc>
 CONFIG  CP = OFF
 CONFIG  WRTSAF = OFF
 CONFIG  WRTD = OFF
 CONFIG  WRTB = OFF
 CONFIG  WDTE = OFF
 CONFIG  XINST = OFF
 CONFIG  LVP = OFF
 CONFIG  STVREN = ON
 CONFIG  PPS1WAY = OFF
 CONFIG  BOREN = OFF
 CONFIG  MVECEN = OFF
 CONFIG  MCLRE = EXTMCLR
 CONFIG  FCMEN = ON
 CONFIG  CLKOUTEN = OFF
 CONFIG  RSTOSC = HFINTOSC_64MHZ
 CONFIG  FEXTOSC = OFF

;********************************************************************************

;Set aside memory locations for variables
;  Shared/Access RAM = (SA)
ACTIONMASK                       EQU    1293          ; 0x50D (SA)
ACTIONNO                         EQU    1296          ; 0x510 (SA)
ADREADPORT                       EQU    1297          ; 0x511 (SA)
ARP_RESOLVE                      EQU    1298          ; 0x512 (SA)
COMMAND                          EQU    1299          ; 0x513 (SA)
COMMANDCHAR                      EQU    1300          ; 0x514 (SA)
COMMANDMASK                      EQU    1301          ; 0x515 (SA)
COMMANDPIN                       EQU    1302          ; 0x516 (SA)
COMMANDSET                       EQU    1303          ; 0x517 (SA)
COMPORT                          EQU    1304          ; 0x518 (SA)
CONCHAR                          EQU    1305          ; 0x519 (SA)
CONLINES                         EQU    1306          ; 0x51A (SA)
CONSOLE_AVAILABLE                EQU    1307          ; 0x51B (SA)
CONSOLE_READ                     EQU    1308          ; 0x51C (SA)
CONVALUE                         EQU    1309          ; 0x51D (SA)
CONVALUE_E                       EQU    1312          ; 0x520 (SA)
CONVALUE_H                       EQU    1310          ; 0x51E (SA)
CONVALUE_U                       EQU    1311          ; 0x51F (SA)
DELAYTEMP                        EQU    1280          ; 0x500 (SA)
DELAYTEMP2                       EQU    1281          ; 0x501 (SA)
DHCPBYTE                         EQU    1313          ; 0x521 (SA)
DHCPEND                          EQU    1314          ; 0x522 (SA)
DHCPEND_H                        EQU    1315          ; 0x523 (SA)
DHCPINDEX                        EQU    1316          ; 0x524 (SA)
DHCPINDEX_H                      EQU    1317          ; 0x525 (SA)
DHCPNAMEINDEX                    EQU    1318          ; 0x526 (SA)
DHCPOPT                          EQU    1319          ; 0x527 (SA)
DHCPOPTLEN                       EQU    1320          ; 0x528 (SA)
DHCPSLOT                         EQU    1321          ; 0x529 (SA)
DHCPTRY                          EQU    1322          ; 0x52A (SA)
DHCPTYPE                         EQU    1323          ; 0x52B (SA)
DHCPUNICAST                      EQU    1324          ; 0x52C (SA)
DHCPWAITSTART                    EQU    1325          ; 0x52D (SA)
DHCPWAITSTART_E                  EQU    1328          ; 0x530 (SA)
DHCPWAITSTART_H                  EQU    1326          ; 0x52E (SA)
DHCPWAITSTART_U                  EQU    1327          ; 0x52F (SA)
DHCPWANTED                       EQU    1329          ; 0x531 (SA)
DHCP_ANSWERED                    EQU    1330          ; 0x532 (SA)
DHCP_BOUND                       EQU    1331          ; 0x533 (SA)
DHCP_DNS1                        EQU    1332          ; 0x534 (SA)
DHCP_DNS2                        EQU    1333          ; 0x535 (SA)
DHCP_DNS3                        EQU    1334          ; 0x536 (SA)
DHCP_DNS4                        EQU    1335          ; 0x537 (SA)
DHCP_ELAPSED                     EQU    1336          ; 0x538 (SA)
DHCP_ELAPSED_E                   EQU    1339          ; 0x53B (SA)
DHCP_ELAPSED_H                   EQU    1337          ; 0x539 (SA)
DHCP_ELAPSED_U                   EQU    1338          ; 0x53A (SA)
DHCP_LEASETIME                   EQU    1340          ; 0x53C (SA)
DHCP_LEASETIME_E                 EQU    1343          ; 0x53F (SA)
DHCP_LEASETIME_H                 EQU    1341          ; 0x53D (SA)
DHCP_LEASETIME_U                 EQU    1342          ; 0x53E (SA)
DHCP_POS                         EQU    1344          ; 0x540 (SA)
DHCP_POS_H                       EQU    1345          ; 0x541 (SA)
DHCP_RENEW                       EQU    1346          ; 0x542 (SA)
DHCP_RETRYCOUNTDOWN              EQU    1347          ; 0x543 (SA)
DHCP_RXDNS1                      EQU    1348          ; 0x544 (SA)
DHCP_RXDNS2                      EQU    1349          ; 0x545 (SA)
DHCP_RXDNS3                      EQU    1350          ; 0x546 (SA)
DHCP_RXDNS4                      EQU    1351          ; 0x547 (SA)
DHCP_RXIP1                       EQU    1352          ; 0x548 (SA)
DHCP_RXIP2                       EQU    1353          ; 0x549 (SA)
DHCP_RXIP3                       EQU    1354          ; 0x54A (SA)
DHCP_RXIP4                       EQU    1355          ; 0x54B (SA)
DHCP_RXLEASE                     EQU    1356          ; 0x54C (SA)
DHCP_RXLEASE_E                   EQU    1359          ; 0x54F (SA)
DHCP_RXLEASE_H                   EQU    1357          ; 0x54D (SA)
DHCP_RXLEASE_U                   EQU    1358          ; 0x54E (SA)
DHCP_RXMASK1                     EQU    1360          ; 0x550 (SA)
DHCP_RXMASK2                     EQU    1361          ; 0x551 (SA)
DHCP_RXMASK3                     EQU    1362          ; 0x552 (SA)
DHCP_RXMASK4                     EQU    1363          ; 0x553 (SA)
DHCP_RXROUTER1                   EQU    1364          ; 0x554 (SA)
DHCP_RXROUTER2                   EQU    1365          ; 0x555 (SA)
DHCP_RXROUTER3                   EQU    1366          ; 0x556 (SA)
DHCP_RXROUTER4                   EQU    1367          ; 0x557 (SA)
DHCP_RXSERVER1                   EQU    1368          ; 0x558 (SA)
DHCP_RXSERVER2                   EQU    1369          ; 0x559 (SA)
DHCP_RXSERVER3                   EQU    1370          ; 0x55A (SA)
DHCP_RXSERVER4                   EQU    1371          ; 0x55B (SA)
DHCP_RXTYPE                      EQU    1372          ; 0x55C (SA)
DHCP_SERVER1                     EQU    1373          ; 0x55D (SA)
DHCP_SERVER2                     EQU    1374          ; 0x55E (SA)
DHCP_SERVER3                     EQU    1375          ; 0x55F (SA)
DHCP_SERVER4                     EQU    1376          ; 0x560
DHCP_START                       EQU    1377          ; 0x561
DHCP_TICK                        EQU    1378          ; 0x562
DHCP_WAITFOR                     EQU    1379          ; 0x563
DHCP_XID                         EQU    1380          ; 0x564
DHCP_XID_E                       EQU    1383          ; 0x567
DHCP_XID_H                       EQU    1381          ; 0x565
DHCP_XID_U                       EQU    1382          ; 0x566
DISCOVERYINDEX                   EQU    1384          ; 0x568
DISCOVERYINDEX_H                 EQU    1385          ; 0x569
DISCOVERYVALUE                   EQU    1386          ; 0x56A
DNSCHAR                          EQU    1387          ; 0x56B
DNSCLASS                         EQU    1388          ; 0x56C
DNSCLASS_H                       EQU    1389          ; 0x56D
DNSCOUNT                         EQU    1390          ; 0x56E
DNSFINAL                         EQU    1391          ; 0x56F
DNSINDEX                         EQU    1392          ; 0x570
DNSIP1                           EQU    1393          ; 0x571
DNSIP2                           EQU    1394          ; 0x572
DNSIP3                           EQU    1395          ; 0x573
DNSIP4                           EQU    1396          ; 0x574
DNSLABEL                         EQU    1397          ; 0x575
DNSLABELPOS                      EQU    1398          ; 0x576
DNSLABELPOS_H                    EQU    1399          ; 0x577
DNSLEN                           EQU    1400          ; 0x578
DNSRCODE                         EQU    1401          ; 0x579
DNSRDLENGTH                      EQU    1402          ; 0x57A
DNSRDLENGTH_H                    EQU    1403          ; 0x57B
DNSSET1                          EQU    1404          ; 0x57C
DNSSET2                          EQU    1405          ; 0x57D
DNSSET3                          EQU    1406          ; 0x57E
DNSSET4                          EQU    1407          ; 0x57F
DNSSLOT                          EQU    1408          ; 0x580
DNSSTART                         EQU    1409          ; 0x581
DNSSTART_E                       EQU    1412          ; 0x584
DNSSTART_H                       EQU    1410          ; 0x582
DNSSTART_U                       EQU    1411          ; 0x583
DNSSTATUS                        EQU    1413          ; 0x585
DNSTRY                           EQU    1414          ; 0x586
DNSTYPE                          EQU    1415          ; 0x587
DNSTYPE_H                        EQU    1416          ; 0x588
DNSWAITMS                        EQU    1417          ; 0x589
DNSWAITMS_H                      EQU    1418          ; 0x58A
DNS_ANSWERED                     EQU    1419          ; 0x58B
DNS_END                          EQU    1420          ; 0x58C
DNS_END_H                        EQU    1421          ; 0x58D
DNS_ID                           EQU    1422          ; 0x58E
DNS_ID_H                         EQU    1423          ; 0x58F
DNS_IP1                          EQU    1424          ; 0x590
DNS_IP2                          EQU    1425          ; 0x591
DNS_IP3                          EQU    1426          ; 0x592
DNS_IP4                          EQU    1427          ; 0x593
DNS_POS                          EQU    1428          ; 0x594
DNS_POS_H                        EQU    1429          ; 0x595
DNS_RESULT                       EQU    1430          ; 0x596
DNS_RXIP1                        EQU    1431          ; 0x597
DNS_RXIP2                        EQU    1432          ; 0x598
DNS_RXIP3                        EQU    1433          ; 0x599
DNS_RXIP4                        EQU    1434          ; 0x59A
DNS_SENDQUERY                    EQU    1435          ; 0x59B
DNS_SERVERIP1                    EQU    1436          ; 0x59C
DNS_SERVERIP2                    EQU    1437          ; 0x59D
DNS_SERVERIP3                    EQU    1438          ; 0x59E
DNS_SERVERIP4                    EQU    1439          ; 0x59F
DNS_SKIPNAME                     EQU    1440          ; 0x5A0
DNS_STATUS                       EQU    1441          ; 0x5A1
ENC_LINKUP                       EQU    1442          ; 0x5A2
ENC_TRANSMIT                     EQU    1443          ; 0x5A3
ETHFRAME                         EQU    8871          ; 0x22A7
FNLSL                            EQU    1444          ; 0x5A4
FNLSL_E                          EQU    1447          ; 0x5A7
FNLSL_H                          EQU    1445          ; 0x5A5
FNLSL_U                          EQU    1446          ; 0x5A6
FNLSR                            EQU    1448          ; 0x5A8
FNLSR_E                          EQU    1451          ; 0x5AB
FNLSR_H                          EQU    1449          ; 0x5A9
FNLSR_U                          EQU    1450          ; 0x5AA
FRAMEISMYMAC                     EQU    1452          ; 0x5AC
FWBUILD                          EQU    7848          ; 0x1EA8
FWBUILDNO                        EQU    1453          ; 0x5AD
FWBUILDNO_H                      EQU    1454          ; 0x5AE
FWCHAR                           EQU    1455          ; 0x5AF
FWDIGITPOS                       EQU    1456          ; 0x5B0
FWINDEX                          EQU    1457          ; 0x5B1
FWNAME                           EQU    8056          ; 0x1F78
FWTIME                           EQU    7942          ; 0x1F06
FWTWODIGITS                      EQU    1458          ; 0x5B2
GCBBUILDSTR                      EQU    8206          ; 0x200E
GCBBUILDTIMESTR                  EQU    8165          ; 0x1FE5
HTTPBYTE                         EQU    1459          ; 0x5B3
HTTPCOUNT                        EQU    1460          ; 0x5B4
HTTPCOUNT_H                      EQU    1461          ; 0x5B5
HTTPEMITBYTE                     EQU    1462          ; 0x5B6
HTTPINDEX                        EQU    1463          ; 0x5B7
HTTPINDEX_H                      EQU    1464          ; 0x5B8
HTTPLENGTH                       EQU    1465          ; 0x5B9
HTTPLENGTH_H                     EQU    1466          ; 0x5BA
HTTPLENINDEX                     EQU    1467          ; 0x5BB
HTTPLENINDEX_H                   EQU    1468          ; 0x5BC
HTTPOFFSET                       EQU    1469          ; 0x5BD
HTTPOFFSET_H                     EQU    1470          ; 0x5BE
HTTPPATHCHAR                     EQU    1471          ; 0x5BF
HTTPPATHNEXT                     EQU    1472          ; 0x5C0
HTTPVALUENO                      EQU    1473          ; 0x5C1
HTTPVALUES                       EQU    1474          ; 0x5C2
HTTPVALUES_H                     EQU    1475          ; 0x5C3
HTTP_FROM                        EQU    1476          ; 0x5C4
HTTP_FROM_H                      EQU    1477          ; 0x5C5
HTTP_HEADLENGTH                  EQU    1478          ; 0x5C6
HTTP_HEADLENGTH_H                EQU    1479          ; 0x5C7
HTTP_JSON                        EQU    1480          ; 0x5C8
HTTP_PAGEBYTE                    EQU    1481          ; 0x5C9
HTTP_PAGELENGTH                  EQU    1482          ; 0x5CA
HTTP_PAGELENGTH_H                EQU    1483          ; 0x5CB
HTTP_PAGENO                      EQU    1484          ; 0x5CC
HTTP_PAGETYPE                    EQU    1485          ; 0x5CD
HTTP_PAGEVALUE                   EQU    1486          ; 0x5CE
HTTP_POS                         EQU    1487          ; 0x5CF
HTTP_POS_H                       EQU    1488          ; 0x5D0
HTTP_REPLY                       EQU    1489          ; 0x5D1
HTTP_ROUTE                       EQU    1490          ; 0x5D2
HTTP_STREAMPOS                   EQU    1491          ; 0x5D3
HTTP_STREAMPOS_H                 EQU    1492          ; 0x5D4
HTTP_TO                          EQU    1493          ; 0x5D5
HTTP_TO_H                        EQU    1494          ; 0x5D6
INCHAR                           EQU    1495          ; 0x5D7
IP1                              EQU    1496          ; 0x5D8
IP2                              EQU    1497          ; 0x5D9
IP3                              EQU    1498          ; 0x5DA
IP4                              EQU    1499          ; 0x5DB
IPBCLENGTH                       EQU    1500          ; 0x5DC
IPBCLENGTH_H                     EQU    1501          ; 0x5DD
IPBCPROTO                        EQU    1502          ; 0x5DE
IPTO1                            EQU    1503          ; 0x5DF
IPTO2                            EQU    1504          ; 0x5E0
IPTO3                            EQU    1505          ; 0x5E1
IPTO4                            EQU    1506          ; 0x5E2
IPTOLENGTH                       EQU    1507          ; 0x5E3
IPTOLENGTH_H                     EQU    1508          ; 0x5E4
IPTOPROTO                        EQU    1509          ; 0x5E5
IPTOSLOT                         EQU    1510          ; 0x5E6
IP_LENGTH                        EQU    1511          ; 0x5E7
IP_LENGTH_H                      EQU    1512          ; 0x5E8
IP_RESOLVENEXTHOP                EQU    1513          ; 0x5E9
IP_RXBROADCAST                   EQU    1514          ; 0x5EA
JSONBYTE                         EQU    1515          ; 0x5EB
JSONINDEX                        EQU    1516          ; 0x5EC
JSONINDEX_H                      EQU    1517          ; 0x5ED
JSONLENGTH                       EQU    1518          ; 0x5EE
JSONLENGTH_H                     EQU    1519          ; 0x5EF
JSONVALUENO                      EQU    1520          ; 0x5F0
LASTSECOND                       EQU    1521          ; 0x5F1
LASTSECOND_E                     EQU    1524          ; 0x5F4
LASTSECOND_H                     EQU    1522          ; 0x5F2
LASTSECOND_U                     EQU    1523          ; 0x5F3
LEAPYEAR                         EQU    1525          ; 0x5F5
LEAPYEAR_H                       EQU    1526          ; 0x5F6
LEN                              EQU    1527          ; 0x5F7
MILLIS                           EQU    1528          ; 0x5F8
MILLIS_E                         EQU    1531          ; 0x5FB
MILLIS_H                         EQU    1529          ; 0x5F9
MILLIS_U                         EQU    1530          ; 0x5FA
MONTHNO                          EQU    1532          ; 0x5FC
MONTHYEAR                        EQU    1533          ; 0x5FD
MONTHYEAR_H                      EQU    1534          ; 0x5FE
MQTTBYTE                         EQU    1535          ; 0x5FF
MQTTCMDCHAR                      EQU    1536          ; 0x600
MQTTCOUNT                        EQU    1537          ; 0x601
MQTTCOUNT_H                      EQU    1538          ; 0x602
MQTTDISCINDEX                    EQU    1539          ; 0x603
MQTTDISCREMAINING                EQU    1540          ; 0x604
MQTTDISCREMAINING_H              EQU    1541          ; 0x605
MQTTDISCTOPIC                    EQU    8290          ; 0x2062
MQTTINDEX                        EQU    1542          ; 0x606
MQTTINDEX_H                      EQU    1543          ; 0x607
MQTTLENGTH                       EQU    1544          ; 0x608
MQTTNEXT                         EQU    1545          ; 0x609
MQTTNEXT_H                       EQU    1546          ; 0x60A
MQTTOFFSET                       EQU    1547          ; 0x60B
MQTTOFFSET_H                     EQU    1548          ; 0x60C
MQTTPAYLOAD                      EQU    1549          ; 0x60D
MQTTPAYLOAD_H                    EQU    1550          ; 0x60E
MQTTPOS                          EQU    1551          ; 0x60F
MQTTPOS_H                        EQU    1552          ; 0x610
MQTTPREFIX                       EQU    7983          ; 0x1F2F
MQTTPUBSTART                     EQU    1553          ; 0x611
MQTTPUBSTART_H                   EQU    1554          ; 0x612
MQTTPUBSTOP                      EQU    1555          ; 0x613
MQTTPUBSTOP_H                    EQU    1556          ; 0x614
MQTTSETTING                      EQU    1557          ; 0x615
MQTTSTOP                         EQU    1558          ; 0x616
MQTTSTOP_H                       EQU    1559          ; 0x617
MQTTTCPSTATE                     EQU    1560          ; 0x618
MQTTTEXTINDEX                    EQU    1561          ; 0x619
MQTTTOPIC                        EQU    1562          ; 0x61A
MQTTTOPICLENGTH                  EQU    1564          ; 0x61C
MQTTTOPICLENGTH_H                EQU    1565          ; 0x61D
MQTTTOPIC_H                      EQU    1563          ; 0x61B
MQTTTYPE                         EQU    1566          ; 0x61E
MQTTVALUE                        EQU    1567          ; 0x61F
MQTT_ANNOUNCEPENDING             EQU    1568          ; 0x620
MQTT_DISCOVERYBYTE               EQU    1569          ; 0x621
MQTT_DISCOVERYLENGTH             EQU    1570          ; 0x622
MQTT_DISCOVERYLENGTH_H           EQU    1571          ; 0x623
MQTT_ONLINEPENDING               EQU    1572          ; 0x624
MQTT_PUBLISHLEFT                 EQU    1573          ; 0x625
MQTT_QUIETSECONDS                EQU    1574          ; 0x626
MQTT_RETRYLEFT                   EQU    1575          ; 0x627
MQTT_STATE                       EQU    1576          ; 0x628
MQTT_TX                          EQU    8513          ; 0x2141
MQTT_TXEXTRA                     EQU    1577          ; 0x629
MQTT_TXEXTRA_H                   EQU    1578          ; 0x62A
MQTT_TXLENGTH                    EQU    1579          ; 0x62B
MQTT_WAITLEFT                    EQU    1580          ; 0x62C
MSCTR_                           EQU    1581          ; 0x62D
MSCTR__E                         EQU    1584          ; 0x630
MSCTR__H                         EQU    1582          ; 0x62E
MSCTR__U                         EQU    1583          ; 0x62F
NET_GATEWAY1                     EQU    1585          ; 0x631
NET_GATEWAY2                     EQU    1586          ; 0x632
NET_GATEWAY3                     EQU    1587          ; 0x633
NET_GATEWAY4                     EQU    1588          ; 0x634
NET_IP1                          EQU    1589          ; 0x635
NET_IP2                          EQU    1590          ; 0x636
NET_IP3                          EQU    1591          ; 0x637
NET_IP4                          EQU    1592          ; 0x638
NET_MASK1                        EQU    1593          ; 0x639
NET_MASK2                        EQU    1594          ; 0x63A
NET_MASK3                        EQU    1595          ; 0x63B
NET_MASK4                        EQU    1596          ; 0x63C
NEXTHOP1                         EQU    1597          ; 0x63D
NEXTHOP2                         EQU    1598          ; 0x63E
NEXTHOP3                         EQU    1599          ; 0x63F
NEXTHOP4                         EQU    1600          ; 0x640
NUMBITS                          EQU    1601          ; 0x641
OFFSET                           EQU    1602          ; 0x642
PAGEBYTE                         EQU    1603          ; 0x643
PAGECONFIG_MAPPING               EQU    8127          ; 0x1FBF
PAGECONFIG_MAPPINGTYPE           EQU    8089          ; 0x1F99
PAGEHOME_MAPPING                 EQU    8030          ; 0x1F5E
PAGEHOME_MAPPINGTYPE             EQU    8004          ; 0x1F44
PAGEINDEX                        EQU    1604          ; 0x644
PAGEINDEX_H                      EQU    1605          ; 0x645
PAGELENGTH                       EQU    1606          ; 0x646
PAGELENGTH_H                     EQU    1607          ; 0x647
PAGENO                           EQU    1608          ; 0x648
PAGESOLUTION_MAPPING             EQU    8453          ; 0x2105
PAGESOLUTION_MAPPINGTYPE         EQU    8393          ; 0x20C9
PAGEVALUE                        EQU    7878          ; 0x1EC6
PART                             EQU    7838          ; 0x1E9E
PARTNO                           EQU    1609          ; 0x649
PATHCHAR                         EQU    1610          ; 0x64A
PINGINDEX                        EQU    1611          ; 0x64B
PINGIR                           EQU    1612          ; 0x64C
PINGLENGTH                       EQU    1613          ; 0x64D
PINGLENGTH_H                     EQU    1614          ; 0x64E
PINGNO                           EQU    1615          ; 0x64F
PINGREPLIED                      EQU    1616          ; 0x650
PINGSEQ                          EQU    1617          ; 0x651
PINGSEQ_H                        EQU    1618          ; 0x652
PINGSIZE                         EQU    1619          ; 0x653
PINGSIZE_H                       EQU    1620          ; 0x654
PINGSTART                        EQU    1621          ; 0x655
PINGSTART_E                      EQU    1624          ; 0x658
PINGSTART_H                      EQU    1622          ; 0x656
PINGSTART_U                      EQU    1623          ; 0x657
PINGTIME                         EQU    1625          ; 0x659
PINGTIME_E                       EQU    1628          ; 0x65C
PINGTIME_H                       EQU    1626          ; 0x65A
PINGTIME_U                       EQU    1627          ; 0x65B
PIP1                             EQU    1629          ; 0x65D
PIP2                             EQU    1630          ; 0x65E
PIP3                             EQU    1631          ; 0x65F
PIP4                             EQU    1632          ; 0x660
PRINTLEN                         EQU    1633          ; 0x661
PRIP1                            EQU    1634          ; 0x662
PRIP2                            EQU    1635          ; 0x663
PRIP3                            EQU    1636          ; 0x664
PRIP4                            EQU    1637          ; 0x665
READAD                           EQU    1638          ; 0x666
READIP1                          EQU    1639          ; 0x667
READIP2                          EQU    1640          ; 0x668
READIP3                          EQU    1641          ; 0x669
READIP4                          EQU    1642          ; 0x66A
READIPOK                         EQU    1643          ; 0x66B
READOK                           EQU    1644          ; 0x66C
REQUESTCOUNT                     EQU    1645          ; 0x66D
RIGNAME                          EQU    7865          ; 0x1EB9
SAVEFSR0H                        EQU    1646          ; 0x66E
SAVEFSR0L                        EQU    1647          ; 0x66F
SAVESYSBYTETEMPX                 EQU    1648          ; 0x670
SAVESYSTEMP1                     EQU    1649          ; 0x671
SAVESYSTEMP1_H                   EQU    1650          ; 0x672
SAVESYSWORDTEMPA                 EQU    1651          ; 0x673
SAVESYSWORDTEMPA_H               EQU    1652          ; 0x674
SAVESYSWORDTEMPB                 EQU    1653          ; 0x675
SAVESYSWORDTEMPB_H               EQU    1654          ; 0x676
SERDATA                          EQU    1655          ; 0x677
SERPRINTVAL                      EQU    1656          ; 0x678
SERPRINTVAL_E                    EQU    1659          ; 0x67B
SERPRINTVAL_H                    EQU    1657          ; 0x679
SERPRINTVAL_U                    EQU    1658          ; 0x67A
SERRX_AVAILABLE                  EQU    1660          ; 0x67C
SERRX_BUFFER                     EQU    8614          ; 0x21A6
SERRX_HEAD                       EQU    1661          ; 0x67D
SERRX_HEAD_H                     EQU    1662          ; 0x67E
SERRX_NEXT                       EQU    1663          ; 0x67F
SERRX_NEXT_H                     EQU    1664          ; 0x680
SERRX_READ                       EQU    1665          ; 0x681
SERRX_TAIL                       EQU    1666          ; 0x682
SERRX_TAIL_H                     EQU    1667          ; 0x683
SETGW1                           EQU    1668          ; 0x684
SETGW2                           EQU    1669          ; 0x685
SETGW3                           EQU    1670          ; 0x686
SETGW4                           EQU    1671          ; 0x687
SETIP1                           EQU    1672          ; 0x688
SETIP2                           EQU    1673          ; 0x689
SETIP3                           EQU    1674          ; 0x68A
SETIP4                           EQU    1675          ; 0x68B
SETMASK1                         EQU    1676          ; 0x68C
SETMASK2                         EQU    1677          ; 0x68D
SETMASK3                         EQU    1678          ; 0x68E
SETMASK4                         EQU    1679          ; 0x68F
SNTPCOUNTDOWN                    EQU    1680          ; 0x690
SNTPCOUNTDOWN_H                  EQU    1681          ; 0x691
SNTPDAYS                         EQU    1682          ; 0x692
SNTPDAYSINYEAR                   EQU    1686          ; 0x696
SNTPDAYSINYEAR_H                 EQU    1687          ; 0x697
SNTPDAYS_E                       EQU    1685          ; 0x695
SNTPDAYS_H                       EQU    1683          ; 0x693
SNTPDAYS_U                       EQU    1684          ; 0x694
SNTPHOURSECONDS                  EQU    1688          ; 0x698
SNTPHOURSECONDS_E                EQU    1691          ; 0x69B
SNTPHOURSECONDS_H                EQU    1689          ; 0x699
SNTPHOURSECONDS_U                EQU    1690          ; 0x69A
SNTPINDEX                        EQU    1692          ; 0x69C
SNTPMONTHDAYS                    EQU    1693          ; 0x69D
SNTPNEW                          EQU    1694          ; 0x69E
SNTPNEW_E                        EQU    1697          ; 0x6A1
SNTPNEW_H                        EQU    1695          ; 0x69F
SNTPNEW_U                        EQU    1696          ; 0x6A0
SNTPREST                         EQU    1698          ; 0x6A2
SNTPREST_E                       EQU    1701          ; 0x6A5
SNTPREST_H                       EQU    1699          ; 0x6A3
SNTPREST_U                       EQU    1700          ; 0x6A4
SNTPSET1                         EQU    1702          ; 0x6A6
SNTPSET2                         EQU    1703          ; 0x6A7
SNTPSET3                         EQU    1704          ; 0x6A8
SNTPSET4                         EQU    1705          ; 0x6A9
SNTPSLOT                         EQU    1706          ; 0x6AA
SNTPSTART                        EQU    1707          ; 0x6AB
SNTPSTART_E                      EQU    1710          ; 0x6AE
SNTPSTART_H                      EQU    1708          ; 0x6AC
SNTPSTART_U                      EQU    1709          ; 0x6AD
SNTPSTEPDIFF                     EQU    1711          ; 0x6AF
SNTPSTEPDIFF_E                   EQU    1714          ; 0x6B2
SNTPSTEPDIFF_H                   EQU    1712          ; 0x6B0
SNTPSTEPDIFF_U                   EQU    1713          ; 0x6B1
SNTPSTEPRUN                      EQU    1715          ; 0x6B3
SNTPSTEPRUN_E                    EQU    1718          ; 0x6B6
SNTPSTEPRUN_H                    EQU    1716          ; 0x6B4
SNTPSTEPRUN_U                    EQU    1717          ; 0x6B5
SNTPUNIX                         EQU    1719          ; 0x6B7
SNTPUNIX_E                       EQU    1722          ; 0x6BA
SNTPUNIX_H                       EQU    1720          ; 0x6B8
SNTPUNIX_U                       EQU    1721          ; 0x6B9
SNTP_ANSWERED                    EQU    1723          ; 0x6BB
SNTP_DAY                         EQU    1724          ; 0x6BC
SNTP_DAYSINMONTH                 EQU    1725          ; 0x6BD
SNTP_HELD                        EQU    1726          ; 0x6BE
SNTP_HELDMILLIS                  EQU    1727          ; 0x6BF
SNTP_HELDMILLIS_E                EQU    1730          ; 0x6C2
SNTP_HELDMILLIS_H                EQU    1728          ; 0x6C0
SNTP_HELDMILLIS_U                EQU    1729          ; 0x6C1
SNTP_HELDSECONDS                 EQU    1731          ; 0x6C3
SNTP_HELDSECONDS_E               EQU    1734          ; 0x6C6
SNTP_HELDSECONDS_H               EQU    1732          ; 0x6C4
SNTP_HELDSECONDS_U               EQU    1733          ; 0x6C5
SNTP_HOUR                        EQU    1735          ; 0x6C7
SNTP_ISLEAP                      EQU    1736          ; 0x6C8
SNTP_MINUTE                      EQU    1737          ; 0x6C9
SNTP_MONTH                       EQU    1738          ; 0x6CA
SNTP_NONCE                       EQU    1739          ; 0x6CB
SNTP_NONCE_E                     EQU    1742          ; 0x6CE
SNTP_NONCE_H                     EQU    1740          ; 0x6CC
SNTP_NONCE_U                     EQU    1741          ; 0x6CD
SNTP_REJECTED                    EQU    1743          ; 0x6CF
SNTP_REJECTS                     EQU    1744          ; 0x6D0
SNTP_REJECTS_H                   EQU    1745          ; 0x6D1
SNTP_REQUEST                     EQU    1746          ; 0x6D2
SNTP_SECOND                      EQU    1747          ; 0x6D3
SNTP_SECONDS                     EQU    1748          ; 0x6D4
SNTP_SECONDS_E                   EQU    1751          ; 0x6D7
SNTP_SECONDS_H                   EQU    1749          ; 0x6D5
SNTP_SECONDS_U                   EQU    1750          ; 0x6D6
SNTP_SERVERIP1                   EQU    1752          ; 0x6D8
SNTP_SERVERIP2                   EQU    1753          ; 0x6D9
SNTP_SERVERIP3                   EQU    1754          ; 0x6DA
SNTP_SERVERIP4                   EQU    1755          ; 0x6DB
SNTP_STEPOK                      EQU    1756          ; 0x6DC
SNTP_STRATUM                     EQU    1757          ; 0x6DD
SNTP_SYNCMILLIS                  EQU    1758          ; 0x6DE
SNTP_SYNCMILLIS_E                EQU    1761          ; 0x6E1
SNTP_SYNCMILLIS_H                EQU    1759          ; 0x6DF
SNTP_SYNCMILLIS_U                EQU    1760          ; 0x6E0
SNTP_VALID                       EQU    1762          ; 0x6E2
SNTP_YEAR                        EQU    1763          ; 0x6E3
SNTP_YEAR_H                      EQU    1764          ; 0x6E4
SOLSPITENTHS                     EQU    1765          ; 0x6E5
SOLSPITENTHS_H                   EQU    1766          ; 0x6E6
SOLUTIONVALUE                    EQU    1767          ; 0x6E7
SOLVALUENO                       EQU    1768          ; 0x6E8
SPICLOCKMODE                     EQU    1769          ; 0x6E9
SPICURRENTMODE                   EQU    1770          ; 0x6EA
SPIRXDATA                        EQU    1771          ; 0x6EB
SPITXDATA                        EQU    1772          ; 0x6EC
STACKLINK                        EQU    1773          ; 0x6ED
STACK_DHCPEVENT                  EQU    1774          ; 0x6EE
STACK_ENCRESETREPORT             EQU    1775          ; 0x6EF
STACK_ENCRESETS                  EQU    1776          ; 0x6F0
STACK_ENCRESETS_H                EQU    1777          ; 0x6F1
STACK_LEASEFIXED                 EQU    1778          ; 0x6F2
STACK_LINKTENTHS                 EQU    1779          ; 0x6F3
STACK_LINKTENTHS_H               EQU    1780          ; 0x6F4
STACK_SPIREPORTED                EQU    1781          ; 0x6F5
STACK_SPIREPORTED_H              EQU    1782          ; 0x6F6
STACK_STARTADDRESS               EQU    1783          ; 0x6F7
STACK_TICK                       EQU    1784          ; 0x6F8
STAT_DHCPACKS                    EQU    1785          ; 0x6F9
STAT_DHCPACKS_H                  EQU    1786          ; 0x6FA
STAT_DHCPBAD                     EQU    1787          ; 0x6FB
STAT_DHCPBAD_H                   EQU    1788          ; 0x6FC
STAT_DHCPNAKS                    EQU    1789          ; 0x6FD
STAT_DHCPNAKS_H                  EQU    1790          ; 0x6FE
STAT_DHCPOFFERS                  EQU    1791          ; 0x6FF
STAT_DHCPOFFERS_H                EQU    1792          ; 0x700
STAT_DHCPRENEWALS                EQU    1793          ; 0x701
STAT_DHCPRENEWALS_H              EQU    1794          ; 0x702
STAT_DHCPSENT                    EQU    1795          ; 0x703
STAT_DHCPSENT_H                  EQU    1796          ; 0x704
STAT_DHCPTIMEOUTS                EQU    1797          ; 0x705
STAT_DHCPTIMEOUTS_H              EQU    1798          ; 0x706
STAT_DNSANSWERS                  EQU    1799          ; 0x707
STAT_DNSANSWERS_H                EQU    1800          ; 0x708
STAT_DNSBAD                      EQU    1801          ; 0x709
STAT_DNSBAD_H                    EQU    1802          ; 0x70A
STAT_DNSERRORS                   EQU    1803          ; 0x70B
STAT_DNSERRORS_H                 EQU    1804          ; 0x70C
STAT_DNSNOTFOUND                 EQU    1805          ; 0x70D
STAT_DNSNOTFOUND_H               EQU    1806          ; 0x70E
STAT_DNSQUERIES                  EQU    1807          ; 0x70F
STAT_DNSQUERIES_H                EQU    1808          ; 0x710
STAT_DNSTIMEOUTS                 EQU    1809          ; 0x711
STAT_DNSTIMEOUTS_H               EQU    1810          ; 0x712
STAT_HTTPACTIONS                 EQU    1811          ; 0x713
STAT_HTTPACTIONS_H               EQU    1812          ; 0x714
STAT_HTTPNOTFOUND                EQU    1813          ; 0x715
STAT_HTTPNOTFOUND_H              EQU    1814          ; 0x716
STAT_HTTPPAGES                   EQU    1815          ; 0x717
STAT_HTTPPAGES_H                 EQU    1816          ; 0x718
STAT_SNTPBAD                     EQU    1817          ; 0x719
STAT_SNTPBAD_H                   EQU    1818          ; 0x71A
STAT_SNTPNOROUTE                 EQU    1819          ; 0x71B
STAT_SNTPNOROUTE_H               EQU    1820          ; 0x71C
STAT_SNTPREPLIES                 EQU    1821          ; 0x71D
STAT_SNTPREPLIES_H               EQU    1822          ; 0x71E
STAT_SNTPREQUESTS                EQU    1823          ; 0x71F
STAT_SNTPREQUESTS_H              EQU    1824          ; 0x720
STAT_SNTPTIMEOUTS                EQU    1825          ; 0x721
STAT_SNTPTIMEOUTS_H              EQU    1826          ; 0x722
STAT_SYSLOGNOSERVER              EQU    1827          ; 0x723
STAT_SYSLOGNOSERVER_H            EQU    1828          ; 0x724
STAT_SYSLOGSENT                  EQU    1829          ; 0x725
STAT_SYSLOGSENT_H                EQU    1830          ; 0x726
STAT_UDPSENT                     EQU    1831          ; 0x727
STAT_UDPSENT_H                   EQU    1832          ; 0x728
STRINGPOINTER                    EQU    1833          ; 0x729
SYSARRAYTEMP1                    EQU    1834          ; 0x72A
SYSARRAYTEMP1_H                  EQU    1835          ; 0x72B
SYSARRAYTEMP2                    EQU    1836          ; 0x72C
SYSARRAYTEMP2_H                  EQU    1837          ; 0x72D
SYSARRAYTEMP3                    EQU    1838          ; 0x72E
SYSARRAYTEMP4                    EQU    1839          ; 0x72F
SYSBSR                           EQU    1840          ; 0x730
SYSBYTETEMPA                     EQU    1285          ; 0x505 (SA)
SYSBYTETEMPB                     EQU    1289          ; 0x509 (SA)
SYSBYTETEMPX                     EQU    1280          ; 0x500 (SA)
SYSCALCTEMPA                     EQU    1285          ; 0x505 (SA)
SYSCALCTEMPA_E                   EQU    1288          ; 0x508 (SA)
SYSCALCTEMPA_H                   EQU    1286          ; 0x506 (SA)
SYSCALCTEMPA_U                   EQU    1287          ; 0x507 (SA)
SYSCHARCOUNT                     EQU    1841          ; 0x731
SYSCONTEXTHANDLER                EQU    1842          ; 0x732
SYSCONTEXTHANDLER_H              EQU    1843          ; 0x733
SYSDHCPNAMEHANDLER               EQU    1844          ; 0x734
SYSDHCPNAMEHANDLER_H             EQU    1845          ; 0x735
SYSDIVLOOP                       EQU    1284          ; 0x504 (SA)
SYSDIVMULTA                      EQU    1287          ; 0x507 (SA)
SYSDIVMULTA_H                    EQU    1288          ; 0x508 (SA)
SYSDIVMULTB                      EQU    1291          ; 0x50B (SA)
SYSDIVMULTB_H                    EQU    1292          ; 0x50C (SA)
SYSDIVMULTX                      EQU    1282          ; 0x502 (SA)
SYSDIVMULTX_H                    EQU    1283          ; 0x503 (SA)
SYSDNSNAMEHANDLER                EQU    1846          ; 0x736
SYSDNSNAMEHANDLER_H              EQU    1847          ; 0x737
SYSDNSQNAMEHANDLER               EQU    1848          ; 0x738
SYSDNSQNAMEHANDLER_H             EQU    1849          ; 0x739
SYSFORLOOPABSVALUE8              EQU    1850          ; 0x73A
SYSFORLOOPABSVALUE8_H            EQU    1851          ; 0x73B
SYSFORLOOPSTEP7                  EQU    1852          ; 0x73C
SYSFORLOOPSTEP7_H                EQU    1853          ; 0x73D
SYSFWTEXTHANDLER                 EQU    1854          ; 0x73E
SYSFWTEXTHANDLER_H               EQU    1855          ; 0x73F
SYSINTSTATESAVE0                 EQU    1856          ; 0x740
SYSLENTEMPHANDLER                EQU    1857          ; 0x741
SYSLENTEMPHANDLER_H              EQU    1858          ; 0x742
SYSLOGBUILTCOUNT                 EQU    1859          ; 0x743
SYSLOGBUILTFROM                  EQU    1860          ; 0x744
SYSLOGBUILTINDEX                 EQU    1861          ; 0x745
SYSLOGCOUNT                      EQU    1862          ; 0x746
SYSLOGCOUNT_H                    EQU    1863          ; 0x747
SYSLOGDIGIT                      EQU    1864          ; 0x748
SYSLOGDIVISOR                    EQU    1865          ; 0x749
SYSLOGDIVISOR_H                  EQU    1866          ; 0x74A
SYSLOGHEXVALUE                   EQU    1867          ; 0x74B
SYSLOGINDEX                      EQU    1868          ; 0x74C
SYSLOGNIBBLE                     EQU    1869          ; 0x74D
SYSLOGSTARTED                    EQU    1870          ; 0x74E
SYSLOGVALUE                      EQU    1871          ; 0x74F
SYSLOGVALUE_H                    EQU    1872          ; 0x750
SYSLOG_BEGIN                     EQU    1873          ; 0x751
SYSLOG_BUILDTIME                 EQU    7962          ; 0x1F1A
SYSLOG_POS                       EQU    1874          ; 0x752
SYSLOG_POS_H                     EQU    1875          ; 0x753
SYSLOG_RESETCAUSE                EQU    1876          ; 0x754
SYSLOG_SLOT                      EQU    1877          ; 0x755
SYSLONGDIVMULTA                  EQU    1878          ; 0x756
SYSLONGDIVMULTA_E                EQU    1881          ; 0x759
SYSLONGDIVMULTA_H                EQU    1879          ; 0x757
SYSLONGDIVMULTA_U                EQU    1880          ; 0x758
SYSLONGDIVMULTB                  EQU    1882          ; 0x75A
SYSLONGDIVMULTB_E                EQU    1885          ; 0x75D
SYSLONGDIVMULTB_H                EQU    1883          ; 0x75B
SYSLONGDIVMULTB_U                EQU    1884          ; 0x75C
SYSLONGDIVMULTX                  EQU    1886          ; 0x75E
SYSLONGDIVMULTX_E                EQU    1889          ; 0x761
SYSLONGDIVMULTX_H                EQU    1887          ; 0x75F
SYSLONGDIVMULTX_U                EQU    1888          ; 0x760
SYSLONGTEMPA                     EQU    1285          ; 0x505 (SA)
SYSLONGTEMPA_E                   EQU    1288          ; 0x508 (SA)
SYSLONGTEMPA_H                   EQU    1286          ; 0x506 (SA)
SYSLONGTEMPA_U                   EQU    1287          ; 0x507 (SA)
SYSLONGTEMPB                     EQU    1289          ; 0x509 (SA)
SYSLONGTEMPB_E                   EQU    1292          ; 0x50C (SA)
SYSLONGTEMPB_H                   EQU    1290          ; 0x50A (SA)
SYSLONGTEMPB_U                   EQU    1291          ; 0x50B (SA)
SYSLONGTEMPX                     EQU    1280          ; 0x500 (SA)
SYSLONGTEMPX_E                   EQU    1283          ; 0x503 (SA)
SYSLONGTEMPX_H                   EQU    1281          ; 0x501 (SA)
SYSLONGTEMPX_U                   EQU    1282          ; 0x502 (SA)
SYSLOOKUPNAMEHANDLER             EQU    1890          ; 0x762
SYSLOOKUPNAMEHANDLER_H           EQU    1891          ; 0x763
SYSMQTTTEXTHANDLER               EQU    1892          ; 0x764
SYSMQTTTEXTHANDLER_H             EQU    1893          ; 0x765
SYSPRINTBUFFER                   EQU    7854          ; 0x1EAE
SYSPRINTBUFFLEN                  EQU    1894          ; 0x766
SYSPRINTDATAHANDLER              EQU    1895          ; 0x767
SYSPRINTDATAHANDLER_H            EQU    1896          ; 0x768
SYSPRINTTEMP                     EQU    1897          ; 0x769
SYSREPEATTEMP1                   EQU    1898          ; 0x76A
SYSREPEATTEMP1_H                 EQU    1899          ; 0x76B
SYSREPEATTEMP2                   EQU    1900          ; 0x76C
SYSREPEATTEMP2_H                 EQU    1901          ; 0x76D
SYSREPEATTEMP3                   EQU    1902          ; 0x76E
SYSREPEATTEMP3_H                 EQU    1903          ; 0x76F
SYSREPEATTEMP4                   EQU    1904          ; 0x770
SYSREPEATTEMP5                   EQU    1905          ; 0x771
SYSREPEATTEMP6                   EQU    1906          ; 0x772
SYSSTATUS                        EQU    1295          ; 0x50F (SA)
SYSSTRDATA                       EQU    1907          ; 0x773
SYSSTRINGA                       EQU    1287          ; 0x507 (SA)
SYSSTRINGA_H                     EQU    1288          ; 0x508 (SA)
SYSSTRINGLENGTH                  EQU    1286          ; 0x506 (SA)
SYSSTRINGPARAM1                  EQU    7924          ; 0x1EF4
SYSSTRINGPARAM2                  EQU    8247          ; 0x2037
SYSSTRINGPARAM3                  EQU    8339          ; 0x2093
SYSSTRINGPARAM4                  EQU    7907          ; 0x1EE3
SYSSTRINGPARAM5                  EQU    7891          ; 0x1ED3
SYSSTRINGTEMP                    EQU    1908          ; 0x774
SYSSYSINSTRINGHANDLER            EQU    1909          ; 0x775
SYSSYSINSTRINGHANDLER_H          EQU    1910          ; 0x776
SYSSYSLOGTEXTHANDLER             EQU    1911          ; 0x777
SYSSYSLOGTEXTHANDLER_H           EQU    1912          ; 0x778
SYSTEMP1                         EQU    1913          ; 0x779
SYSTEMP1_E                       EQU    1916          ; 0x77C
SYSTEMP1_H                       EQU    1914          ; 0x77A
SYSTEMP1_U                       EQU    1915          ; 0x77B
SYSTEMP2                         EQU    1917          ; 0x77D
SYSTEMP2_E                       EQU    1920          ; 0x780
SYSTEMP2_H                       EQU    1918          ; 0x77E
SYSTEMP2_U                       EQU    1919          ; 0x77F
SYSTEMP3                         EQU    1921          ; 0x781
SYSTEMP4                         EQU    1922          ; 0x782
SYSVALTEMP                       EQU    1923          ; 0x783
SYSW                             EQU    1294          ; 0x50E (SA)
SYSWAITTEMP10US                  EQU    1285          ; 0x505 (SA)
SYSWAITTEMPMS                    EQU    1282          ; 0x502 (SA)
SYSWAITTEMPMS_H                  EQU    1283          ; 0x503 (SA)
SYSWAITTEMPS                     EQU    1284          ; 0x504 (SA)
SYSWAITTEMPUS                    EQU    1285          ; 0x505 (SA)
SYSWAITTEMPUS_H                  EQU    1286          ; 0x506 (SA)
SYSWORDTEMPA                     EQU    1285          ; 0x505 (SA)
SYSWORDTEMPA_H                   EQU    1286          ; 0x506 (SA)
SYSWORDTEMPB                     EQU    1289          ; 0x509 (SA)
SYSWORDTEMPB_H                   EQU    1290          ; 0x50A (SA)
SYSWORDTEMPX                     EQU    1280          ; 0x500 (SA)
SYSWORDTEMPX_H                   EQU    1281          ; 0x501 (SA)
TCPCLIENTLENGTH                  EQU    1924          ; 0x784
TCPCLIENTLENGTH_H                EQU    1925          ; 0x785
TCPCON1                          EQU    1926          ; 0x786
TCPCON2                          EQU    1927          ; 0x787
TCPCON3                          EQU    1928          ; 0x788
TCPCON4                          EQU    1929          ; 0x789
TCPCONPORT                       EQU    1930          ; 0x78A
TCPCONPORT_H                     EQU    1931          ; 0x78B
TCPFILLCOUNT                     EQU    1932          ; 0x78C
TCPFILLCOUNT_H                   EQU    1933          ; 0x78D
TCPFILLOFFSET                    EQU    1934          ; 0x78E
TCPFILLOFFSET_H                  EQU    1935          ; 0x78F
TCPSTREAMCLOSE                   EQU    1936          ; 0x790
TCPSTREAMLENGTH                  EQU    1937          ; 0x791
TCPSTREAMLENGTH_H                EQU    1938          ; 0x792
TCP_CLIENTBUSY                   EQU    1939          ; 0x793
TCP_CLIENTSTATE                  EQU    1940          ; 0x794
TCP_CONN                         EQU    1941          ; 0x795
TCP_NEXTCLIENTPORT               EQU    1942          ; 0x796
TCP_NEXTCLIENTPORT_H             EQU    1943          ; 0x797
TCP_RXDATA                       EQU    1944          ; 0x798
TCP_RXDATA_H                     EQU    1945          ; 0x799
TCP_RXLENGTH                     EQU    1946          ; 0x79A
TCP_RXLENGTH_H                   EQU    1947          ; 0x79B
TICKRESULT                       EQU    1948          ; 0x79C
TIMENOW                          EQU    1949          ; 0x79D
TIMENOW_E                        EQU    1952          ; 0x7A0
TIMENOW_H                        EQU    1950          ; 0x79E
TIMENOW_U                        EQU    1951          ; 0x79F
TMRPOST                          EQU    1953          ; 0x7A1
TMRPRES                          EQU    1954          ; 0x7A2
TMRSOURCE                        EQU    1955          ; 0x7A3
TWODIGITS                        EQU    1956          ; 0x7A4
UDP_RXDSTPORT                    EQU    1957          ; 0x7A5
UDP_RXDSTPORT_H                  EQU    1958          ; 0x7A6
UDP_RXSRCPORT                    EQU    1959          ; 0x7A7
UDP_RXSRCPORT_H                  EQU    1960          ; 0x7A8
UDP_SEGLENGTH                    EQU    1961          ; 0x7A9
UDP_SEGLENGTH_H                  EQU    1962          ; 0x7AA
UDP_SEND                         EQU    1963          ; 0x7AB
VAL                              EQU    1964          ; 0x7AC
VALUENO                          EQU    1966          ; 0x7AE
VAL_H                            EQU    1965          ; 0x7AD
WIZ2ADDR                         EQU    1967          ; 0x7AF
WIZ2ADDR_H                       EQU    1968          ; 0x7B0
WIZ2BLK                          EQU    1969          ; 0x7B1
WIZ2BUCOUNT                      EQU    1970          ; 0x7B2
WIZ2BUCOUNT_H                    EQU    1971          ; 0x7B3
WIZ2BUPTR                        EQU    1972          ; 0x7B4
WIZ2BUPTR_H                      EQU    1973          ; 0x7B5
WIZ2BYTE                         EQU    1974          ; 0x7B6
WIZ2JUNK                         EQU    1975          ; 0x7B7
WIZ2LEN                          EQU    1976          ; 0x7B8
WIZ2LEN_H                        EQU    1977          ; 0x7B9
WIZ2OFF                          EQU    1978          ; 0x7BA
WIZ2OFF_H                        EQU    1979          ; 0x7BB
WIZ2ROOM                         EQU    1980          ; 0x7BC
WIZ2ROOM_H                       EQU    1981          ; 0x7BD
WIZ2RW                           EQU    1982          ; 0x7BE
WIZ2SOCK                         EQU    1983          ; 0x7BF
WIZ5200_BURST                    EQU    1984          ; 0x7C0
WIZ5200_BURST_H                  EQU    1985          ; 0x7C1
WIZARIP1                         EQU    1986          ; 0x7C2
WIZARIP2                         EQU    1987          ; 0x7C3
WIZARIP3                         EQU    1988          ; 0x7C4
WIZARIP4                         EQU    1989          ; 0x7C5
WIZBLK                           EQU    1990          ; 0x7C6
WIZBUCOUNT                       EQU    1991          ; 0x7C7
WIZBUCOUNT_H                     EQU    1992          ; 0x7C8
WIZBUPTR                         EQU    1993          ; 0x7C9
WIZBUPTR_H                       EQU    1994          ; 0x7CA
WIZCCWAIT                        EQU    1995          ; 0x7CB
WIZCKINDEX                       EQU    1996          ; 0x7CC
WIZCKINDEX_H                     EQU    1997          ; 0x7CD
WIZCKLENGTH                      EQU    1998          ; 0x7CE
WIZCKLENGTH_H                    EQU    1999          ; 0x7CF
WIZCKSUM                         EQU    2000          ; 0x7D0
WIZCKSUM_E                       EQU    2003          ; 0x7D3
WIZCKSUM_H                       EQU    2001          ; 0x7D1
WIZCKSUM_U                       EQU    2002          ; 0x7D2
WIZCKWORD                        EQU    2004          ; 0x7D4
WIZCKWORD_H                      EQU    2005          ; 0x7D5
WIZCMD                           EQU    2006          ; 0x7D6
WIZCMDSOCK                       EQU    2007          ; 0x7D7
WIZCMDWAIT                       EQU    2008          ; 0x7D8
WIZCOSOCK                        EQU    2009          ; 0x7D9
WIZECIR                          EQU    2010          ; 0x7DA
WIZECLENGTH                      EQU    2011          ; 0x7DB
WIZECLENGTH_H                    EQU    2012          ; 0x7DC
WIZECPORT                        EQU    2013          ; 0x7DD
WIZECPORT_H                      EQU    2014          ; 0x7DE
WIZECREAD                        EQU    2015          ; 0x7DF
WIZECREAD_H                      EQU    2016          ; 0x7E0
WIZECSIZE                        EQU    2017          ; 0x7E1
WIZECSIZE_H                      EQU    2018          ; 0x7E2
WIZECWAIT                        EQU    2019          ; 0x7E3
WIZGW1                           EQU    2020          ; 0x7E4
WIZGW2                           EQU    2021          ; 0x7E5
WIZGW3                           EQU    2022          ; 0x7E6
WIZGW4                           EQU    2023          ; 0x7E7
WIZINITSOCK                      EQU    2024          ; 0x7E8
WIZIP1                           EQU    2025          ; 0x7E9
WIZIP2                           EQU    2026          ; 0x7EA
WIZIP3                           EQU    2027          ; 0x7EB
WIZIP4                           EQU    2028          ; 0x7EC
WIZLEN                           EQU    2029          ; 0x7ED
WIZLEN_H                         EQU    2030          ; 0x7EE
WIZLKREG                         EQU    2031          ; 0x7EF
WIZLSPORT                        EQU    2032          ; 0x7F0
WIZLSPORT_H                      EQU    2033          ; 0x7F1
WIZLSSOCK                        EQU    2034          ; 0x7F2
WIZMASK1                         EQU    2035          ; 0x7F3
WIZMASK2                         EQU    2036          ; 0x7F4
WIZMASK3                         EQU    2037          ; 0x7F5
WIZMASK4                         EQU    2038          ; 0x7F6
WIZMGGW                          EQU    2039          ; 0x7F7
WIZMGNET                         EQU    2040          ; 0x7F8
WIZOFF                           EQU    2041          ; 0x7F9
WIZOFF_H                         EQU    2042          ; 0x7FA
WIZOPMODE                        EQU    2043          ; 0x7FB
WIZOPPORT                        EQU    2044          ; 0x7FC
WIZOPPORT_H                      EQU    2045          ; 0x7FD
WIZOPSOCK                        EQU    2046          ; 0x7FE
WIZPMCOUNT                       EQU    2047          ; 0x7FF
WIZPMCOUNT_H                     EQU    2048          ; 0x800
WIZPMFREE                        EQU    2049          ; 0x801
WIZPMFREE_H                      EQU    2050          ; 0x802
WIZPMIR                          EQU    2051          ; 0x803
WIZPMNOW                         EQU    2052          ; 0x804
WIZPMNOW_H                       EQU    2053          ; 0x805
WIZPMSOCK                        EQU    2054          ; 0x806
WIZPRADDR                        EQU    2055          ; 0x807
WIZPRADDR_H                      EQU    2056          ; 0x808
WIZPRINDEX                       EQU    2057          ; 0x809
WIZPROBE5200                     EQU    2058          ; 0x80A
WIZPROBE5500                     EQU    2059          ; 0x80B
WIZR16ADDR                       EQU    2060          ; 0x80C
WIZR16ADDR_H                     EQU    2061          ; 0x80D
WIZR16BLK                        EQU    2062          ; 0x80E
WIZR16BYTE                       EQU    2063          ; 0x80F
WIZR16DATA                       EQU    2064          ; 0x810
WIZR16DATA_H                     EQU    2065          ; 0x811
WIZR16SOCK                       EQU    2066          ; 0x812
WIZRDADDR                        EQU    2067          ; 0x813
WIZRDADDR_H                      EQU    2068          ; 0x814
WIZRDBLK                         EQU    2069          ; 0x815
WIZRDCOUNT                       EQU    2070          ; 0x816
WIZRDCOUNT_H                     EQU    2071          ; 0x817
WIZRDDATA                        EQU    2072          ; 0x818
WIZRDPTR                         EQU    2073          ; 0x819
WIZRDPTR_H                       EQU    2074          ; 0x81A
WIZRDSOCK                        EQU    2075          ; 0x81B
WIZRSNEW                         EQU    2076          ; 0x81C
WIZRSNEW_H                       EQU    2077          ; 0x81D
WIZRSOLD                         EQU    2078          ; 0x81E
WIZRSOLD_H                       EQU    2079          ; 0x81F
WIZRSSOCK                        EQU    2080          ; 0x820
WIZRW                            EQU    2081          ; 0x821
WIZRXBYTE                        EQU    2082          ; 0x822
WIZRXCHUNK                       EQU    2083          ; 0x823
WIZRXCHUNK_H                     EQU    2084          ; 0x824
WIZRXCOUNT                       EQU    2085          ; 0x825
WIZRXCOUNT_H                     EQU    2086          ; 0x826
WIZRXPTR                         EQU    2087          ; 0x827
WIZRXPTR_H                       EQU    2088          ; 0x828
WIZRXSOCK                        EQU    2089          ; 0x829
WIZRXTO                          EQU    2090          ; 0x82A
WIZRXTO_H                        EQU    2091          ; 0x82B
WIZSDDSTPORT                     EQU    2092          ; 0x82C
WIZSDDSTPORT_H                   EQU    2093          ; 0x82D
WIZSDLENGTH                      EQU    2094          ; 0x82E
WIZSDLENGTH_H                    EQU    2095          ; 0x82F
WIZSDSLOT                        EQU    2096          ; 0x830
WIZSDSRCPORT                     EQU    2097          ; 0x831
WIZSDSRCPORT_H                   EQU    2098          ; 0x832
WIZSHINDEX                       EQU    2099          ; 0x833
WIZSOCK                          EQU    2100          ; 0x834
WIZSPISEEN                       EQU    2101          ; 0x835
WIZSTSOCK                        EQU    2102          ; 0x836
WIZSUSOCK                        EQU    2103          ; 0x837
WIZSVCONN                        EQU    2104          ; 0x838
WIZSVINDEX                       EQU    2105          ; 0x839
WIZSVREAD                        EQU    2106          ; 0x83A
WIZSVREAD_H                      EQU    2107          ; 0x83B
WIZSVSIZE                        EQU    2108          ; 0x83C
WIZSVSIZE_H                      EQU    2109          ; 0x83D
WIZSVSOCK                        EQU    2110          ; 0x83E
WIZSVSTATE                       EQU    2111          ; 0x83F
WIZTFNEW                         EQU    2112          ; 0x840
WIZTFNEW_H                       EQU    2113          ; 0x841
WIZTFOLD                         EQU    2114          ; 0x842
WIZTFOLD_H                       EQU    2115          ; 0x843
WIZTFSOCK                        EQU    2116          ; 0x844
WIZTICKSOCK                      EQU    2117          ; 0x845
WIZTSRAW                         EQU    2118          ; 0x846
WIZTSSOCK                        EQU    2119          ; 0x847
WIZTXCHUNK                       EQU    2120          ; 0x848
WIZTXCHUNK_H                     EQU    2121          ; 0x849
WIZTXCOUNT                       EQU    2122          ; 0x84A
WIZTXCOUNT_H                     EQU    2123          ; 0x84B
WIZTXFROM                        EQU    2124          ; 0x84C
WIZTXFROM_H                      EQU    2125          ; 0x84D
WIZTXJUNK                        EQU    2126          ; 0x84E
WIZTXPTR                         EQU    2127          ; 0x84F
WIZTXPTR_H                       EQU    2128          ; 0x850
WIZTXSOCK                        EQU    2129          ; 0x851
WIZUSLENGTH                      EQU    2130          ; 0x852
WIZUSLENGTH_H                    EQU    2131          ; 0x853
WIZUSPORT                        EQU    2132          ; 0x854
WIZUSPORT_H                      EQU    2133          ; 0x855
WIZUSREAD                        EQU    2134          ; 0x856
WIZUSREAD_H                      EQU    2135          ; 0x857
WIZUSSIZE                        EQU    2136          ; 0x858
WIZUSSIZE_H                      EQU    2137          ; 0x859
WIZUSSOCK                        EQU    2138          ; 0x85A
WIZUTCOUNT                       EQU    2139          ; 0x85B
WIZUTCOUNT_H                     EQU    2140          ; 0x85C
WIZUTDST                         EQU    2141          ; 0x85D
WIZUTDST_H                       EQU    2142          ; 0x85E
WIZUTIR                          EQU    2143          ; 0x85F
WIZUTLENGTH                      EQU    2144          ; 0x860
WIZUTLENGTH_H                    EQU    2145          ; 0x861
WIZUTSOCK                        EQU    2146          ; 0x862
WIZUTSRC                         EQU    2147          ; 0x863
WIZUTSRC_H                       EQU    2148          ; 0x864
WIZUTWAIT                        EQU    2149          ; 0x865
WIZW16ADDR                       EQU    2150          ; 0x866
WIZW16ADDR_H                     EQU    2151          ; 0x867
WIZW16BLK                        EQU    2152          ; 0x868
WIZW16DATA                       EQU    2153          ; 0x869
WIZW16DATA_H                     EQU    2154          ; 0x86A
WIZW16JUNK                       EQU    2155          ; 0x86B
WIZW16SOCK                       EQU    2156          ; 0x86C
WIZWDSOCK                        EQU    2157          ; 0x86D
WIZWDSTATE                       EQU    2158          ; 0x86E
WIZWRADDR                        EQU    2159          ; 0x86F
WIZWRADDR_H                      EQU    2160          ; 0x870
WIZWRBLK                         EQU    2161          ; 0x871
WIZWRDATA                        EQU    2162          ; 0x872
WIZWRJUNK                        EQU    2163          ; 0x873
WIZWRSOCK                        EQU    2164          ; 0x874
WIZ_BURST                        EQU    2165          ; 0x875
WIZ_BURST_H                      EQU    2166          ; 0x876
WIZ_CHECKALIVE                   EQU    2167          ; 0x877
WIZ_CHIPVERSION                  EQU    2168          ; 0x878
WIZ_CONNOF                       EQU    2169          ; 0x879
WIZ_CURSOCK                      EQU    2170          ; 0x87A
WIZ_HANDLED                      EQU    7834          ; 0x1E9A
WIZ_IDLE                         EQU    7830          ; 0x1E96
WIZ_INIT                         EQU    2171          ; 0x87B
WIZ_LASTSTATE                    EQU    7826          ; 0x1E92
WIZ_LINKCOUNT                    EQU    2172          ; 0x87C
WIZ_LINKISUP                     EQU    2173          ; 0x87D
WIZ_LINKREGISTER                 EQU    2174          ; 0x87E
WIZ_LOSTCOUNT                    EQU    2175          ; 0x87F
WIZ_MASKGATEWAYOK                EQU    2176          ; 0x880
WIZ_MODEL                        EQU    2177          ; 0x881
WIZ_MODEL_H                      EQU    2178          ; 0x882
WIZ_READ                         EQU    2179          ; 0x883
WIZ_READ16                       EQU    2180          ; 0x884
WIZ_READ16_H                     EQU    2181          ; 0x885
WIZ_RXSIZE                       EQU    2182          ; 0x886
WIZ_RXSIZE_H                     EQU    2183          ; 0x887
WIZ_SENDING                      EQU    7822          ; 0x1E8E
WIZ_SENDSTART                    EQU    7814          ; 0x1E86
WIZ_SETUPINTACT                  EQU    2184          ; 0x888
WIZ_SLOTIP1                      EQU    2185          ; 0x889
WIZ_SLOTIP2                      EQU    2186          ; 0x88A
WIZ_SLOTIP3                      EQU    2187          ; 0x88B
WIZ_SLOTIP4                      EQU    2188          ; 0x88C
WIZ_SPIERRORS                    EQU    2189          ; 0x88D
WIZ_SPIERRORS_H                  EQU    2190          ; 0x88E
WIZ_SPIFLAGS                     EQU    2191          ; 0x88F
WIZ_STATUS                       EQU    2192          ; 0x890
WIZ_STREAMCLOSE                  EQU    7810          ; 0x1E82
WIZ_STREAMING                    EQU    7806          ; 0x1E7E
WIZ_STREAMLENGTH                 EQU    7798          ; 0x1E76
WIZ_STREAMOFFSET                 EQU    7790          ; 0x1E6E
WIZ_TCPSTATE                     EQU    2193          ; 0x891
WIZ_TXFREE                       EQU    2194          ; 0x892
WIZ_TXFREE_H                     EQU    2195          ; 0x893
WIZ_UDPDST1                      EQU    2196          ; 0x894
WIZ_UDPDST2                      EQU    2197          ; 0x895
WIZ_UDPDST3                      EQU    2198          ; 0x896
WIZ_UDPDST4                      EQU    2199          ; 0x897
WIZ_UDPPORT                      EQU    2200          ; 0x898
WIZ_UDPPORT_H                    EQU    2201          ; 0x899
_HEXPICAS                        EQU    7786          ; 0x1E6A

;STRING LENGTHS
FWBUILD_STRING_LENGTH            EQU       5
FWNAME_STRING_LENGTH             EQU      32
FWTIME_STRING_LENGTH             EQU      19
GCBBUILDSTR_STRING_LENGTH        EQU      40
GCBBUILDTIMESTR_STRING_LENGTH    EQU      40
MQTTDISCTOPIC_STRING_LENGTH      EQU      48
MQTTPREFIX_STRING_LENGTH         EQU      20
RIGNAME_STRING_LENGTH            EQU      12
SYSLOG_BUILDTIME_STRING_LENGTH   EQU      20
SYSSTRINGPARAM1_STRING_LENGTH    EQU      17
SYSSTRINGPARAM2_STRING_LENGTH    EQU      42
SYSSTRINGPARAM3_STRING_LENGTH    EQU      53
SYSSTRINGPARAM4_STRING_LENGTH    EQU      16
SYSSTRINGPARAM5_STRING_LENGTH    EQU      15
_HEXPICAS_STRING_LENGTH          EQU       3

;********************************************************************************

;Alias variables
AFSR0 EQU 1257
AFSR0_H EQU 1258
SYSETHFRAME_23 EQU 8894
SYSETHFRAME_26 EQU 8897
SYSETHFRAME_278 EQU 9149
SYSETHFRAME_34 EQU 8905
SYSETHFRAME_36 EQU 8907
SYSETHFRAME_38 EQU 8909
SYSETHFRAME_42 EQU 8913
SYSETHFRAME_43 EQU 8914
SYSETHFRAME_44 EQU 8915
SYSETHFRAME_45 EQU 8916
SYSETHFRAME_46 EQU 8917
SYSETHFRAME_48 EQU 8919
SYSETHFRAME_52 EQU 8923
SYSETHFRAME_54 EQU 8925
SYSETHFRAME_58 EQU 8929
SYSETHFRAME_66 EQU 8937
SYSETHFRAME_70 EQU 8941
SYSETHFRAME_82 EQU 8953
SYSFNLSLBYTE EQU 1444
SYSFNLSRLONG EQU 1448
SYSFNLSRLONG_H EQU 1449
SYSFNLSRLONG_U EQU 1450
SYSFNLSRLONG_E EQU 1451
SYSHTTP_PAGEBYTEBYTE EQU 1481
SYSHTTP_PAGELENGTHWORD EQU 1482
SYSHTTP_PAGELENGTHWORD_H EQU 1483
SYSHTTP_PAGETYPEBYTE EQU 1485
SYSHTTP_PAGEVALUEBYTE EQU 1486
SYSHTTP_ROUTEBYTE EQU 1490
SYSMQTT_TX_2 EQU 8515
SYSPAGECONFIG_MAPPINGTYPE_1 EQU 8090
SYSPAGECONFIG_MAPPINGTYPE_10 EQU 8099
SYSPAGECONFIG_MAPPINGTYPE_11 EQU 8100
SYSPAGECONFIG_MAPPINGTYPE_12 EQU 8101
SYSPAGECONFIG_MAPPINGTYPE_13 EQU 8102
SYSPAGECONFIG_MAPPINGTYPE_14 EQU 8103
SYSPAGECONFIG_MAPPINGTYPE_15 EQU 8104
SYSPAGECONFIG_MAPPINGTYPE_16 EQU 8105
SYSPAGECONFIG_MAPPINGTYPE_17 EQU 8106
SYSPAGECONFIG_MAPPINGTYPE_18 EQU 8107
SYSPAGECONFIG_MAPPINGTYPE_19 EQU 8108
SYSPAGECONFIG_MAPPINGTYPE_2 EQU 8091
SYSPAGECONFIG_MAPPINGTYPE_20 EQU 8109
SYSPAGECONFIG_MAPPINGTYPE_21 EQU 8110
SYSPAGECONFIG_MAPPINGTYPE_22 EQU 8111
SYSPAGECONFIG_MAPPINGTYPE_23 EQU 8112
SYSPAGECONFIG_MAPPINGTYPE_24 EQU 8113
SYSPAGECONFIG_MAPPINGTYPE_25 EQU 8114
SYSPAGECONFIG_MAPPINGTYPE_26 EQU 8115
SYSPAGECONFIG_MAPPINGTYPE_27 EQU 8116
SYSPAGECONFIG_MAPPINGTYPE_28 EQU 8117
SYSPAGECONFIG_MAPPINGTYPE_29 EQU 8118
SYSPAGECONFIG_MAPPINGTYPE_3 EQU 8092
SYSPAGECONFIG_MAPPINGTYPE_30 EQU 8119
SYSPAGECONFIG_MAPPINGTYPE_31 EQU 8120
SYSPAGECONFIG_MAPPINGTYPE_32 EQU 8121
SYSPAGECONFIG_MAPPINGTYPE_33 EQU 8122
SYSPAGECONFIG_MAPPINGTYPE_34 EQU 8123
SYSPAGECONFIG_MAPPINGTYPE_35 EQU 8124
SYSPAGECONFIG_MAPPINGTYPE_36 EQU 8125
SYSPAGECONFIG_MAPPINGTYPE_37 EQU 8126
SYSPAGECONFIG_MAPPINGTYPE_4 EQU 8093
SYSPAGECONFIG_MAPPINGTYPE_5 EQU 8094
SYSPAGECONFIG_MAPPINGTYPE_6 EQU 8095
SYSPAGECONFIG_MAPPINGTYPE_7 EQU 8096
SYSPAGECONFIG_MAPPINGTYPE_8 EQU 8097
SYSPAGECONFIG_MAPPINGTYPE_9 EQU 8098
SYSPAGECONFIG_MAPPING_1 EQU 8128
SYSPAGECONFIG_MAPPING_10 EQU 8137
SYSPAGECONFIG_MAPPING_11 EQU 8138
SYSPAGECONFIG_MAPPING_12 EQU 8139
SYSPAGECONFIG_MAPPING_13 EQU 8140
SYSPAGECONFIG_MAPPING_14 EQU 8141
SYSPAGECONFIG_MAPPING_15 EQU 8142
SYSPAGECONFIG_MAPPING_16 EQU 8143
SYSPAGECONFIG_MAPPING_17 EQU 8144
SYSPAGECONFIG_MAPPING_18 EQU 8145
SYSPAGECONFIG_MAPPING_19 EQU 8146
SYSPAGECONFIG_MAPPING_2 EQU 8129
SYSPAGECONFIG_MAPPING_20 EQU 8147
SYSPAGECONFIG_MAPPING_21 EQU 8148
SYSPAGECONFIG_MAPPING_22 EQU 8149
SYSPAGECONFIG_MAPPING_23 EQU 8150
SYSPAGECONFIG_MAPPING_24 EQU 8151
SYSPAGECONFIG_MAPPING_25 EQU 8152
SYSPAGECONFIG_MAPPING_26 EQU 8153
SYSPAGECONFIG_MAPPING_27 EQU 8154
SYSPAGECONFIG_MAPPING_28 EQU 8155
SYSPAGECONFIG_MAPPING_29 EQU 8156
SYSPAGECONFIG_MAPPING_3 EQU 8130
SYSPAGECONFIG_MAPPING_30 EQU 8157
SYSPAGECONFIG_MAPPING_31 EQU 8158
SYSPAGECONFIG_MAPPING_32 EQU 8159
SYSPAGECONFIG_MAPPING_33 EQU 8160
SYSPAGECONFIG_MAPPING_34 EQU 8161
SYSPAGECONFIG_MAPPING_35 EQU 8162
SYSPAGECONFIG_MAPPING_36 EQU 8163
SYSPAGECONFIG_MAPPING_37 EQU 8164
SYSPAGECONFIG_MAPPING_4 EQU 8131
SYSPAGECONFIG_MAPPING_5 EQU 8132
SYSPAGECONFIG_MAPPING_6 EQU 8133
SYSPAGECONFIG_MAPPING_7 EQU 8134
SYSPAGECONFIG_MAPPING_8 EQU 8135
SYSPAGECONFIG_MAPPING_9 EQU 8136
SYSPAGEHOME_MAPPINGTYPE_1 EQU 8005
SYSPAGEHOME_MAPPINGTYPE_10 EQU 8014
SYSPAGEHOME_MAPPINGTYPE_11 EQU 8015
SYSPAGEHOME_MAPPINGTYPE_12 EQU 8016
SYSPAGEHOME_MAPPINGTYPE_13 EQU 8017
SYSPAGEHOME_MAPPINGTYPE_14 EQU 8018
SYSPAGEHOME_MAPPINGTYPE_15 EQU 8019
SYSPAGEHOME_MAPPINGTYPE_16 EQU 8020
SYSPAGEHOME_MAPPINGTYPE_17 EQU 8021
SYSPAGEHOME_MAPPINGTYPE_18 EQU 8022
SYSPAGEHOME_MAPPINGTYPE_19 EQU 8023
SYSPAGEHOME_MAPPINGTYPE_2 EQU 8006
SYSPAGEHOME_MAPPINGTYPE_20 EQU 8024
SYSPAGEHOME_MAPPINGTYPE_21 EQU 8025
SYSPAGEHOME_MAPPINGTYPE_22 EQU 8026
SYSPAGEHOME_MAPPINGTYPE_23 EQU 8027
SYSPAGEHOME_MAPPINGTYPE_24 EQU 8028
SYSPAGEHOME_MAPPINGTYPE_25 EQU 8029
SYSPAGEHOME_MAPPINGTYPE_3 EQU 8007
SYSPAGEHOME_MAPPINGTYPE_4 EQU 8008
SYSPAGEHOME_MAPPINGTYPE_5 EQU 8009
SYSPAGEHOME_MAPPINGTYPE_6 EQU 8010
SYSPAGEHOME_MAPPINGTYPE_7 EQU 8011
SYSPAGEHOME_MAPPINGTYPE_8 EQU 8012
SYSPAGEHOME_MAPPINGTYPE_9 EQU 8013
SYSPAGEHOME_MAPPING_1 EQU 8031
SYSPAGEHOME_MAPPING_10 EQU 8040
SYSPAGEHOME_MAPPING_11 EQU 8041
SYSPAGEHOME_MAPPING_12 EQU 8042
SYSPAGEHOME_MAPPING_13 EQU 8043
SYSPAGEHOME_MAPPING_14 EQU 8044
SYSPAGEHOME_MAPPING_15 EQU 8045
SYSPAGEHOME_MAPPING_16 EQU 8046
SYSPAGEHOME_MAPPING_17 EQU 8047
SYSPAGEHOME_MAPPING_18 EQU 8048
SYSPAGEHOME_MAPPING_19 EQU 8049
SYSPAGEHOME_MAPPING_2 EQU 8032
SYSPAGEHOME_MAPPING_20 EQU 8050
SYSPAGEHOME_MAPPING_21 EQU 8051
SYSPAGEHOME_MAPPING_22 EQU 8052
SYSPAGEHOME_MAPPING_23 EQU 8053
SYSPAGEHOME_MAPPING_24 EQU 8054
SYSPAGEHOME_MAPPING_25 EQU 8055
SYSPAGEHOME_MAPPING_3 EQU 8033
SYSPAGEHOME_MAPPING_4 EQU 8034
SYSPAGEHOME_MAPPING_5 EQU 8035
SYSPAGEHOME_MAPPING_6 EQU 8036
SYSPAGEHOME_MAPPING_7 EQU 8037
SYSPAGEHOME_MAPPING_8 EQU 8038
SYSPAGEHOME_MAPPING_9 EQU 8039
SYSPAGESOLUTION_MAPPINGTYPE_1 EQU 8394
SYSPAGESOLUTION_MAPPINGTYPE_10 EQU 8403
SYSPAGESOLUTION_MAPPINGTYPE_11 EQU 8404
SYSPAGESOLUTION_MAPPINGTYPE_12 EQU 8405
SYSPAGESOLUTION_MAPPINGTYPE_13 EQU 8406
SYSPAGESOLUTION_MAPPINGTYPE_14 EQU 8407
SYSPAGESOLUTION_MAPPINGTYPE_15 EQU 8408
SYSPAGESOLUTION_MAPPINGTYPE_16 EQU 8409
SYSPAGESOLUTION_MAPPINGTYPE_17 EQU 8410
SYSPAGESOLUTION_MAPPINGTYPE_18 EQU 8411
SYSPAGESOLUTION_MAPPINGTYPE_19 EQU 8412
SYSPAGESOLUTION_MAPPINGTYPE_2 EQU 8395
SYSPAGESOLUTION_MAPPINGTYPE_20 EQU 8413
SYSPAGESOLUTION_MAPPINGTYPE_21 EQU 8414
SYSPAGESOLUTION_MAPPINGTYPE_22 EQU 8415
SYSPAGESOLUTION_MAPPINGTYPE_23 EQU 8416
SYSPAGESOLUTION_MAPPINGTYPE_24 EQU 8417
SYSPAGESOLUTION_MAPPINGTYPE_25 EQU 8418
SYSPAGESOLUTION_MAPPINGTYPE_26 EQU 8419
SYSPAGESOLUTION_MAPPINGTYPE_27 EQU 8420
SYSPAGESOLUTION_MAPPINGTYPE_28 EQU 8421
SYSPAGESOLUTION_MAPPINGTYPE_29 EQU 8422
SYSPAGESOLUTION_MAPPINGTYPE_3 EQU 8396
SYSPAGESOLUTION_MAPPINGTYPE_30 EQU 8423
SYSPAGESOLUTION_MAPPINGTYPE_31 EQU 8424
SYSPAGESOLUTION_MAPPINGTYPE_32 EQU 8425
SYSPAGESOLUTION_MAPPINGTYPE_33 EQU 8426
SYSPAGESOLUTION_MAPPINGTYPE_34 EQU 8427
SYSPAGESOLUTION_MAPPINGTYPE_35 EQU 8428
SYSPAGESOLUTION_MAPPINGTYPE_36 EQU 8429
SYSPAGESOLUTION_MAPPINGTYPE_37 EQU 8430
SYSPAGESOLUTION_MAPPINGTYPE_38 EQU 8431
SYSPAGESOLUTION_MAPPINGTYPE_39 EQU 8432
SYSPAGESOLUTION_MAPPINGTYPE_4 EQU 8397
SYSPAGESOLUTION_MAPPINGTYPE_40 EQU 8433
SYSPAGESOLUTION_MAPPINGTYPE_41 EQU 8434
SYSPAGESOLUTION_MAPPINGTYPE_42 EQU 8435
SYSPAGESOLUTION_MAPPINGTYPE_43 EQU 8436
SYSPAGESOLUTION_MAPPINGTYPE_44 EQU 8437
SYSPAGESOLUTION_MAPPINGTYPE_45 EQU 8438
SYSPAGESOLUTION_MAPPINGTYPE_46 EQU 8439
SYSPAGESOLUTION_MAPPINGTYPE_47 EQU 8440
SYSPAGESOLUTION_MAPPINGTYPE_48 EQU 8441
SYSPAGESOLUTION_MAPPINGTYPE_49 EQU 8442
SYSPAGESOLUTION_MAPPINGTYPE_5 EQU 8398
SYSPAGESOLUTION_MAPPINGTYPE_50 EQU 8443
SYSPAGESOLUTION_MAPPINGTYPE_51 EQU 8444
SYSPAGESOLUTION_MAPPINGTYPE_52 EQU 8445
SYSPAGESOLUTION_MAPPINGTYPE_53 EQU 8446
SYSPAGESOLUTION_MAPPINGTYPE_54 EQU 8447
SYSPAGESOLUTION_MAPPINGTYPE_55 EQU 8448
SYSPAGESOLUTION_MAPPINGTYPE_56 EQU 8449
SYSPAGESOLUTION_MAPPINGTYPE_57 EQU 8450
SYSPAGESOLUTION_MAPPINGTYPE_58 EQU 8451
SYSPAGESOLUTION_MAPPINGTYPE_59 EQU 8452
SYSPAGESOLUTION_MAPPINGTYPE_6 EQU 8399
SYSPAGESOLUTION_MAPPINGTYPE_7 EQU 8400
SYSPAGESOLUTION_MAPPINGTYPE_8 EQU 8401
SYSPAGESOLUTION_MAPPINGTYPE_9 EQU 8402
SYSPAGESOLUTION_MAPPING_1 EQU 8454
SYSPAGESOLUTION_MAPPING_10 EQU 8463
SYSPAGESOLUTION_MAPPING_11 EQU 8464
SYSPAGESOLUTION_MAPPING_12 EQU 8465
SYSPAGESOLUTION_MAPPING_13 EQU 8466
SYSPAGESOLUTION_MAPPING_14 EQU 8467
SYSPAGESOLUTION_MAPPING_15 EQU 8468
SYSPAGESOLUTION_MAPPING_16 EQU 8469
SYSPAGESOLUTION_MAPPING_17 EQU 8470
SYSPAGESOLUTION_MAPPING_18 EQU 8471
SYSPAGESOLUTION_MAPPING_19 EQU 8472
SYSPAGESOLUTION_MAPPING_2 EQU 8455
SYSPAGESOLUTION_MAPPING_20 EQU 8473
SYSPAGESOLUTION_MAPPING_21 EQU 8474
SYSPAGESOLUTION_MAPPING_22 EQU 8475
SYSPAGESOLUTION_MAPPING_23 EQU 8476
SYSPAGESOLUTION_MAPPING_24 EQU 8477
SYSPAGESOLUTION_MAPPING_25 EQU 8478
SYSPAGESOLUTION_MAPPING_26 EQU 8479
SYSPAGESOLUTION_MAPPING_27 EQU 8480
SYSPAGESOLUTION_MAPPING_28 EQU 8481
SYSPAGESOLUTION_MAPPING_29 EQU 8482
SYSPAGESOLUTION_MAPPING_3 EQU 8456
SYSPAGESOLUTION_MAPPING_30 EQU 8483
SYSPAGESOLUTION_MAPPING_31 EQU 8484
SYSPAGESOLUTION_MAPPING_32 EQU 8485
SYSPAGESOLUTION_MAPPING_33 EQU 8486
SYSPAGESOLUTION_MAPPING_34 EQU 8487
SYSPAGESOLUTION_MAPPING_35 EQU 8488
SYSPAGESOLUTION_MAPPING_36 EQU 8489
SYSPAGESOLUTION_MAPPING_37 EQU 8490
SYSPAGESOLUTION_MAPPING_38 EQU 8491
SYSPAGESOLUTION_MAPPING_39 EQU 8492
SYSPAGESOLUTION_MAPPING_4 EQU 8457
SYSPAGESOLUTION_MAPPING_40 EQU 8493
SYSPAGESOLUTION_MAPPING_41 EQU 8494
SYSPAGESOLUTION_MAPPING_42 EQU 8495
SYSPAGESOLUTION_MAPPING_43 EQU 8496
SYSPAGESOLUTION_MAPPING_44 EQU 8497
SYSPAGESOLUTION_MAPPING_45 EQU 8498
SYSPAGESOLUTION_MAPPING_46 EQU 8499
SYSPAGESOLUTION_MAPPING_47 EQU 8500
SYSPAGESOLUTION_MAPPING_48 EQU 8501
SYSPAGESOLUTION_MAPPING_49 EQU 8502
SYSPAGESOLUTION_MAPPING_5 EQU 8458
SYSPAGESOLUTION_MAPPING_50 EQU 8503
SYSPAGESOLUTION_MAPPING_51 EQU 8504
SYSPAGESOLUTION_MAPPING_52 EQU 8505
SYSPAGESOLUTION_MAPPING_53 EQU 8506
SYSPAGESOLUTION_MAPPING_54 EQU 8507
SYSPAGESOLUTION_MAPPING_55 EQU 8508
SYSPAGESOLUTION_MAPPING_56 EQU 8509
SYSPAGESOLUTION_MAPPING_57 EQU 8510
SYSPAGESOLUTION_MAPPING_58 EQU 8511
SYSPAGESOLUTION_MAPPING_59 EQU 8512
SYSPAGESOLUTION_MAPPING_6 EQU 8459
SYSPAGESOLUTION_MAPPING_7 EQU 8460
SYSPAGESOLUTION_MAPPING_8 EQU 8461
SYSPAGESOLUTION_MAPPING_9 EQU 8462
SYSPAGEVALUE_1 EQU 7879
SYSPAGEVALUE_10 EQU 7888
SYSPAGEVALUE_11 EQU 7889
SYSPAGEVALUE_12 EQU 7890
SYSPAGEVALUE_2 EQU 7880
SYSPAGEVALUE_3 EQU 7881
SYSPAGEVALUE_4 EQU 7882
SYSPAGEVALUE_5 EQU 7883
SYSPAGEVALUE_6 EQU 7884
SYSPAGEVALUE_7 EQU 7885
SYSPAGEVALUE_8 EQU 7886
SYSPAGEVALUE_9 EQU 7887
SYSPART_1 EQU 7840
SYSPART_1_H EQU 7841
SYSPART_2 EQU 7842
SYSPART_2_H EQU 7843
SYSPART_3 EQU 7844
SYSPART_3_H EQU 7845
SYSPART_4 EQU 7846
SYSPART_4_H EQU 7847
SYSREADADBYTE EQU 1638
SYSWIZ_STREAMING_0 EQU 7806
SYSWIZ_STREAMING_1 EQU 7807
SYSWIZ_STREAMING_3 EQU 7809
SYS_HEXPICAS_0 EQU 7786
SYS_HEXPICAS_1 EQU 7787
SYS_HEXPICAS_2 EQU 7788

;********************************************************************************

;Bit aliases to system variables

;********************************************************************************

;Vectors
	ORG	0
	goto	BASPROGRAMSTART
	ORG	8
	goto	INTERRUPT

;********************************************************************************

;Program_memory_page: 0
	ORG	12
BASPROGRAMSTART
;Call initialisation routines
	call	INITSYS
	call	PPSINIT
	call	INITUSART
	call	INIT_MSCTR_INT
;Enable interrupts
	bsf	INTCON0,GIE,ACCESS

;Start_of_the_main_program
;--------------------------------------------------------------------------------------------------------------------------------
;Test 022 - WIZnet W5200 / W5500: the 020 web site and MQTT over the chip's sockets
;
;Test 020 (18F47Q43 build) on a WIZnet W5200 (or W5500) module in place of the ENC28J60. The chip does ARP, IP, ping and
;TCP; WIZ_Stack.h gives the unchanged ENC28J60_HTTP.h, ENC28J60_MQTT.h and ENC28J60_Console.h their TCP calls on the
;chip's sockets: serial console, web site (dashboard, /c, /s, /v, /t0-/t7), MQTT with Home Assistant. UDP on the chip's
;UDP socket: DHCP (fixed .121 as the fall-back), SNTP (time.nist.gov by DNS), DNS, syslog to the NAS.
;
;Hardware (ENC28J60\hardware\18F47Q43_WIZ): hardwareconfig.h; the module is chosen with WIZ_CHIP below
;Libraries (ENC28J60\libraries): WIZ_Stack.h (WIZ_Driver.h from the board file)
;Configuration and testing: README.md in this folder
;
;Console commands (serial 115200 8N1):
;?  help        d  WIZnet status (version, MAC, addresses, link, sockets)        h  show the address
;p  statistics (STACK_STATS)    l  syslog test message    t  show the time    y  update the time now
;w  renew the lease (or get one)    n  look up DNS_NAME1-3
;"failed <n>": 1 no DNS server, 2 bad name, 3 no answer, 4 name not found, 5 server error
;
;@author    Evan R. Venn
;@licence   GPL
;@date      21/11/2026
;
;Changes:
;03/11/2026  First version, from 020_FULLSTACK_Solution18F.gcb: WIZ_Stack.h, .121 / MAC :08, no UDP modules,
;console keys of ARP, the receive filter and ping removed
;03/11/2026  Solution page shows the SPI clock (value 59, from SPI1BAUD)
;03/11/2026  Phase 2: DHCP, SNTP, DNS and syslog on (STACK_UDP 1)
;03/11/2026  Ping client and UDP echo on; serial to UDP options (STACK_SERIAL_UDP 1 with STACK_CONSOLE 2)
;03/11/2026  Renamed from 022_WIZNET\022_WIZNET_Solution.gcb (now Development\022_WIZNET); the firmware name on /s and in syslog is the file name
;03/11/2026  ReadIP is a Sub with an Out status (ReadIPOk): build 1666 rejects a Function with Out parameters
;03/11/2026  Device name wiz5200-8 (was enc28j60-8): discovery topic homeassistant/device/wiz5200-8/config
;07/11/2026  Home page: Config, Solution and Auto Update on their own line; Update button beside Auto Update while
;it is off (one reading); the Auto Update choice is kept by the browser (a reload or a toggle no
;longer turns it on again)
;21/11/2026  A time answer rejected by the board option SNTP_MAX_STEP_S: console and syslog "Time answer rejected,
;n so far", asked again in 60 s
;--------------------------------------------------------------------------------------------------------------------------------
;----- Hardware: chip, supply, pins, PPS, serial port, SPI speed
;Serial speed: the serial console
;The WIZnet module: 5200 or 5500
;----- Stack modules: 1 = in the program, 0 = not in the program at all
;Serial to UDP (STACK_SERIAL_UDP 1, console 0 or 2): no fixed peer, so serial data goes out as a broadcast to port
;50001 and any sender's datagrams go to the serial port; a datagram ends at a CR, 128 bytes or 20 ms quiet
;----- Test configuration
;This device. MY_IP, IP_NETMASK and IP_GATEWAY are the fixed address (and the fall-back with DHCP)
;Hosts
;Time server: looked up by name with STACK_DNS, else the fixed address - here the router 192.168.0.250 (DNS off)
;DNS: the server for a fixed address (with DHCP the lease names it), and the names n looks up
;Web pages. Each .htm is converted when included: PageHome.htm gives Table PageHome1 and PageHome_Size1;
;PageConfig.htm is longer than one table can be (2048 words), so it gives PageConfig1 to PageConfig3 with
;PageConfig_Size1 to PageConfig_Size3. PageValues.h is the JSON reply, written as a table of character codes
;Build number and time: the compiler counts each build in GCBVersionNumber.cnt and makes GCBBuildStr ("21") and
;GCBBuildTimeStr ("10-31-2026 10:15:00", month-day-year) from it; SOURCEFILE is the program's file name
;Frame buffer: 600 bytes holds the 576-byte datagram every host must accept (DHCP answers are 590-byte frames)
;----- Libraries
;Report each web request on the console (0: off, for room)
;MQTT: the broker (Home Assistant) and the login - a Home Assistant user for this device.
;TYPE THE PASSWORD of that user between the quotes of MQTT_PASSWORD
;Home Assistant discovery: HADiscovery.json (converted when included: Table HADiscovery1, HADiscovery_Size1) is
;published, retained, to this topic after each connection. It names the chip, so it is in the hardware folder
;----- Variables
;Dim LastSecond, TimeNow As Long
;Dim Command, Announce, TickResult As Byte
;Dim SyslogCount As Word
;Dim SntpCountdown As Word
;Dashboard values for the current request, and the number of page requests
;Dim PageValue(12)
;Dim RequestCount As Byte
;Firmware for the configuration page: file name, build time, build number
;Dim FwName As String * 32
;Dim RigName As String * 12
;Dim FwTime As String * 19
;Dim FwBuild As String * 5
;Dim FwBuildNo As Word
;The latest look-up: address and DNS_RESULT_...
;Dim DNS_IP1, DNS_IP2, DNS_IP3, DNS_IP4, DNS_Status As Byte
;----- Main program
;Prevents the terminal becoming active too early, during reprogramming
;wait 2 s
	movlw	2
	movwf	SysWaitTempS,ACCESS
	call	Delay_S
;CONSOLE_Init
	rcall	CONSOLE_INIT
;CONSOLE_CRLF 2
	movlw	2
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;CONSOLE_Print "Test 022 WIZNET" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable15
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable15
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable15
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*15
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "Test 022 WIZNET" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;CONSOLE_Print "MAC " : PrintMACConst : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable16
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable16
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable16
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*4
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "MAC " : PrintMACConst : CONSOLE_CRLF
	call	PRINTMACCONST
;CONSOLE_Print "MAC " : PrintMACConst : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;HardwarePrintConfig
	call	HARDWAREPRINTCONFIG
;If WIZ_Init = 0 Then
	call	FN_WIZ_INIT
	banksel	WIZ_INIT
	movf	WIZ_INIT,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF1
;wait 100 ms
	movlw	100
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	banksel	0
	call	Delay_MS
;End
	bra	BASPROGRAMEND
;End If
ENDIF1
;ShowENCStatus
	banksel	0
	call	SHOWENCSTATUS
;Stack_Init
	call	STACK_INIT
;RAM is not cleared at reset
;RequestCount = 0
	banksel	REQUESTCOUNT
	clrf	REQUESTCOUNT,BANKED
;CONSOLE_Print "DHCP: "
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable17
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable17
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable17
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*6
	banksel	0
	rcall	CONSOLE_PRINT
;If Stack_StartAddress Then
	call	FN_STACK_STARTADDRESS
	banksel	STACK_STARTADDRESS
	movf	STACK_STARTADDRESS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ELSE2_1
;CONSOLE_Print "from " : PrintIP DHCP_Server1, DHCP_Server2, DHCP_Server3, DHCP_Server4 : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable18
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable18
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable18
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*5
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "from " : PrintIP DHCP_Server1, DHCP_Server2, DHCP_Server3, DHCP_Server4 : CONSOLE_CRLF
	movff	DHCP_SERVER1,PRIP1
	movff	DHCP_SERVER2,PRIP2
	movff	DHCP_SERVER3,PRIP3
	movff	DHCP_SERVER4,PRIP4
	call	PRINTIP
;CONSOLE_Print "from " : PrintIP DHCP_Server1, DHCP_Server2, DHCP_Server3, DHCP_Server4 : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;Else
	bra	ENDIF2
ELSE2_1
;CONSOLE_Print "failed, fixed IP" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable19
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable19
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable19
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*16
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "failed, fixed IP" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;End If
ENDIF2
;PrintNetConfig
	call	PRINTNETCONFIG
;SyslogCount = 0
	banksel	SYSLOGCOUNT
	clrf	SYSLOGCOUNT,BANKED
	clrf	SYSLOGCOUNT_H,BANKED
;"Start <program> build <n> <build time>, reset <cause>, DHCP or fixed, MAC, link time, web, MQTT"
;Syslog_SendStart
	banksel	0
	call	SYSLOG_SENDSTART
;UpdateTime
	call	UPDATETIME
;PrintHelp
	call	PRINTHELP
;LastSecond = Millis()
	call	FN_MILLIS
	movff	MILLIS,LASTSECOND
	movff	MILLIS_H,LASTSECOND_H
	movff	MILLIS_U,LASTSECOND_U
	movff	MILLIS_E,LASTSECOND_E
;Do Forever
SysDoLoop_S1
;ENC_Service
	call	ENC_SERVICE
;TimeNow = Millis()
	call	FN_MILLIS
	movff	MILLIS,TIMENOW
	movff	MILLIS_H,TIMENOW_H
	movff	MILLIS_U,TIMENOW_U
	movff	MILLIS_E,TIMENOW_E
;If TimeNow - LastSecond >= 1000 Then
	banksel	LASTSECOND
	movf	LASTSECOND,W,BANKED
	banksel	TIMENOW
	subwf	TIMENOW,W,BANKED
	movwf	SysTemp1,BANKED
	banksel	LASTSECOND_H
	movf	LASTSECOND_H,W,BANKED
	banksel	TIMENOW_H
	subwfb	TIMENOW_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	banksel	LASTSECOND_U
	movf	LASTSECOND_U,W,BANKED
	banksel	TIMENOW_U
	subwfb	TIMENOW_U,W,BANKED
	movwf	SysTemp1_U,BANKED
	banksel	LASTSECOND_E
	movf	LASTSECOND_E,W,BANKED
	banksel	TIMENOW_E
	subwfb	TIMENOW_E,W,BANKED
	movwf	SysTemp1_E,BANKED
	movff	SysTemp1,SysLONGTempA
	movff	SysTemp1_H,SysLONGTempA_H
	movff	SysTemp1_U,SysLONGTempA_U
	movff	SysTemp1_E,SysLONGTempA_E
	movlw	232
	movwf	SysLONGTempB,ACCESS
	movlw	3
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN32
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF3
;LastSecond = LastSecond + 1000
	movlw	232
	banksel	LASTSECOND
	addwf	LASTSECOND,F,BANKED
	movlw	3
	addwfc	LASTSECOND_H,F,BANKED
	movlw	0
	addwfc	LASTSECOND_U,F,BANKED
	movlw	0
	addwfc	LASTSECOND_E,F,BANKED
;TickResult = Stack_Tick
	banksel	0
	call	FN_STACK_TICK
	movff	STACK_TICK,TICKRESULT
;If TickResult = STACK_TICK_LINK_UP Then CONSOLE_Print "Link up" : CONSOLE_CRLF
	banksel	TICKRESULT
	decf	TICKRESULT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF5
;If TickResult = STACK_TICK_LINK_UP Then CONSOLE_Print "Link up" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable20
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable20
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable20
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*7
	banksel	0
	rcall	CONSOLE_PRINT
;If TickResult = STACK_TICK_LINK_UP Then CONSOLE_Print "Link up" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;If TickResult = STACK_TICK_LINK_UP Then CONSOLE_Print "Link up" : CONSOLE_CRLF
ENDIF5
;If TickResult = STACK_TICK_LINK_DOWN Then CONSOLE_Print "Link down" : CONSOLE_CRLF
	movlw	2
	banksel	TICKRESULT
	subwf	TICKRESULT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF6
;If TickResult = STACK_TICK_LINK_DOWN Then CONSOLE_Print "Link down" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable21
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable21
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable21
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*9
	banksel	0
	rcall	CONSOLE_PRINT
;If TickResult = STACK_TICK_LINK_DOWN Then CONSOLE_Print "Link down" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;If TickResult = STACK_TICK_LINK_DOWN Then CONSOLE_Print "Link down" : CONSOLE_CRLF
ENDIF6
;If Stack_DhcpEvent = DHCP_TICK_RENEWED Then CONSOLE_Print "DHCP renewed" : CONSOLE_CRLF
	banksel	STACK_DHCPEVENT
	decf	STACK_DHCPEVENT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF7
;If Stack_DhcpEvent = DHCP_TICK_RENEWED Then CONSOLE_Print "DHCP renewed" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable22
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable22
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable22
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*12
	banksel	0
	rcall	CONSOLE_PRINT
;If Stack_DhcpEvent = DHCP_TICK_RENEWED Then CONSOLE_Print "DHCP renewed" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;If Stack_DhcpEvent = DHCP_TICK_RENEWED Then CONSOLE_Print "DHCP renewed" : CONSOLE_CRLF
ENDIF7
;If Stack_DhcpEvent = DHCP_TICK_FAILED Then CONSOLE_Print "DHCP renew failed" : CONSOLE_CRLF
	movlw	2
	banksel	STACK_DHCPEVENT
	subwf	STACK_DHCPEVENT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF8
;If Stack_DhcpEvent = DHCP_TICK_FAILED Then CONSOLE_Print "DHCP renew failed" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM1
	movlw	low StringTable23
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable23
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable23
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM1
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM1
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM1*17
	banksel	0
	rcall	CONSOLE_PRINT
;If Stack_DhcpEvent = DHCP_TICK_FAILED Then CONSOLE_Print "DHCP renew failed" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	rcall	CONSOLE_CRLF
;If Stack_DhcpEvent = DHCP_TICK_FAILED Then CONSOLE_Print "DHCP renew failed" : CONSOLE_CRLF
ENDIF8
;If Stack_DhcpEvent = DHCP_TICK_EXPIRED Then PrintNetConfig
	movlw	3
	banksel	STACK_DHCPEVENT
	subwf	STACK_DHCPEVENT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF9
;If Stack_DhcpEvent = DHCP_TICK_EXPIRED Then PrintNetConfig
	banksel	0
	call	PRINTNETCONFIG
;If Stack_DhcpEvent = DHCP_TICK_EXPIRED Then PrintNetConfig
ENDIF9
;SntpCountdown--
	movlw	1
	banksel	SNTPCOUNTDOWN
	subwf	SNTPCOUNTDOWN,F,BANKED
	movlw	0
	subwfb	SNTPCOUNTDOWN_H,F,BANKED
;If SntpCountdown = 0 Then UpdateTime
	movff	SNTPCOUNTDOWN,SysWORDTempA
	movff	SNTPCOUNTDOWN_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPEQUAL16
	btfsc	SysByteTempX,0,ACCESS
;If SntpCountdown = 0 Then UpdateTime
	call	UPDATETIME
;If SntpCountdown = 0 Then UpdateTime
;End If
ENDIF3
;If CONSOLE_Available Then
	rcall	FN_CONSOLE_AVAILABLE
	movf	CONSOLE_AVAILABLE,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF4
;Command = CONSOLE_Read
	rcall	FN_CONSOLE_READ
	movff	CONSOLE_READ,COMMAND
;DoCommand Command
	movff	COMMAND,COMMANDCHAR
	call	DOCOMMAND
;End If
ENDIF4
;Loop
	bra	SysDoLoop_S1
SysDoLoop_E1
;----- Test console
;----- Web site: the functions ENC28J60_HTTP.h calls
;----- MQTT: the functions ENC28J60_MQTT.h calls
	banksel	SYSPAGEHOME_MAPPINGTYPE_1
	clrf	SYSPAGEHOME_MAPPINGTYPE_1,BANKED
	setf	SYSPAGEHOME_MAPPING_1,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_2,BANKED
	setf	SYSPAGEHOME_MAPPING_2,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_3,BANKED
	clrf	SYSPAGEHOME_MAPPING_3,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_4,BANKED
	movlw	170
	movwf	SYSPAGEHOME_MAPPING_4,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_5,BANKED
	movlw	85
	movwf	SYSPAGEHOME_MAPPING_5,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_6,BANKED
	clrf	SYSPAGEHOME_MAPPING_6,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_7,BANKED
	movlw	26
	movwf	SYSPAGEHOME_MAPPING_7,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_8,BANKED
	movlw	1
	movwf	SYSPAGEHOME_MAPPING_8,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_9,BANKED
	movlw	1
	movwf	SYSPAGEHOME_MAPPING_9,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_10,BANKED
	clrf	SYSPAGEHOME_MAPPING_10,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_11,BANKED
	clrf	SYSPAGEHOME_MAPPING_11,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_12,BANKED
	clrf	SYSPAGEHOME_MAPPING_12,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_13,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_13,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_14,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_14,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_15,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_15,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_16,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_16,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_17,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_17,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_18,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_18,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_19,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_19,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_20,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_20,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_21,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_21,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_22,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_22,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_23,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_23,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_24,BANKED
	movlw	32
	movwf	SYSPAGEHOME_MAPPING_24,BANKED
	clrf	SYSPAGEHOME_MAPPINGTYPE_25,BANKED
	clrf	SYSPAGEHOME_MAPPING_25,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_1,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_1,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_2,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_2,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_3,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_3,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_4,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_4,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_5,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_5,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_6,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_6,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_7,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_7,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_8,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_8,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_9,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_9,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_10,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_10,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_11,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_11,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_12,BANKED
	movlw	192
	movwf	SYSPAGECONFIG_MAPPING_12,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_13,BANKED
	movlw	168
	movwf	SYSPAGECONFIG_MAPPING_13,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_14,BANKED
	clrf	SYSPAGECONFIG_MAPPING_14,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_15,BANKED
	movlw	3
	movwf	SYSPAGECONFIG_MAPPING_15,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_16,BANKED
	setf	SYSPAGECONFIG_MAPPING_16,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_17,BANKED
	setf	SYSPAGECONFIG_MAPPING_17,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_18,BANKED
	setf	SYSPAGECONFIG_MAPPING_18,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_19,BANKED
	clrf	SYSPAGECONFIG_MAPPING_19,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_20,BANKED
	movlw	192
	movwf	SYSPAGECONFIG_MAPPING_20,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_21,BANKED
	movlw	168
	movwf	SYSPAGECONFIG_MAPPING_21,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_22,BANKED
	clrf	SYSPAGECONFIG_MAPPING_22,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_23,BANKED
	movlw	250
	movwf	SYSPAGECONFIG_MAPPING_23,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_24,BANKED
	movlw	192
	movwf	SYSPAGECONFIG_MAPPING_24,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_25,BANKED
	movlw	168
	movwf	SYSPAGECONFIG_MAPPING_25,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_26,BANKED
	clrf	SYSPAGECONFIG_MAPPING_26,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_27,BANKED
	movlw	250
	movwf	SYSPAGECONFIG_MAPPING_27,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_28,BANKED
	clrf	SYSPAGECONFIG_MAPPING_28,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_29,BANKED
	movlw	30
	movwf	SYSPAGECONFIG_MAPPING_29,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_30,BANKED
	movlw	192
	movwf	SYSPAGECONFIG_MAPPING_30,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_31,BANKED
	clrf	SYSPAGECONFIG_MAPPING_31,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_32,BANKED
	clrf	SYSPAGECONFIG_MAPPING_32,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_33,BANKED
	movlw	3
	movwf	SYSPAGECONFIG_MAPPING_33,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_34,BANKED
	clrf	SYSPAGECONFIG_MAPPING_34,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_35,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_35,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_36,BANKED
	movlw	2
	movwf	SYSPAGECONFIG_MAPPING_36,BANKED
	clrf	SYSPAGECONFIG_MAPPINGTYPE_37,BANKED
	movlw	1
	movwf	SYSPAGECONFIG_MAPPING_37,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_1
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_1,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_1
	movwf	SYSPAGESOLUTION_MAPPING_1,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_2
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_2,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_2
	movwf	SYSPAGESOLUTION_MAPPING_2,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_3
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_3,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_3
	movwf	SYSPAGESOLUTION_MAPPING_3,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_4
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_4,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_4
	movwf	SYSPAGESOLUTION_MAPPING_4,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_5
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_5,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_5
	movwf	SYSPAGESOLUTION_MAPPING_5,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_6
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_6,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_6
	movwf	SYSPAGESOLUTION_MAPPING_6,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_7
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_7,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_7
	movwf	SYSPAGESOLUTION_MAPPING_7,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_8
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_8,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_8
	movwf	SYSPAGESOLUTION_MAPPING_8,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_9
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_9,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_9
	movwf	SYSPAGESOLUTION_MAPPING_9,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_10
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_10,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_10
	movwf	SYSPAGESOLUTION_MAPPING_10,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_11
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_11,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_11
	movwf	SYSPAGESOLUTION_MAPPING_11,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_12
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_12,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_12
	movwf	SYSPAGESOLUTION_MAPPING_12,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_13
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_13,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_13
	movwf	SYSPAGESOLUTION_MAPPING_13,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_14
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_14,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_14
	movwf	SYSPAGESOLUTION_MAPPING_14,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_15
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_15,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_15
	movwf	SYSPAGESOLUTION_MAPPING_15,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_16
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_16,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_16
	movwf	SYSPAGESOLUTION_MAPPING_16,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_17
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_17,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_17
	movwf	SYSPAGESOLUTION_MAPPING_17,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_18
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_18,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_18
	movwf	SYSPAGESOLUTION_MAPPING_18,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_19
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_19,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_19
	movwf	SYSPAGESOLUTION_MAPPING_19,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_20
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_20,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_20
	movwf	SYSPAGESOLUTION_MAPPING_20,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_21
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_21,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_21
	movwf	SYSPAGESOLUTION_MAPPING_21,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_22
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_22,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_22
	movwf	SYSPAGESOLUTION_MAPPING_22,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_23
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_23,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_23
	movwf	SYSPAGESOLUTION_MAPPING_23,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_24
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_24,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_24
	movwf	SYSPAGESOLUTION_MAPPING_24,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_25
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_25,BANKED
	movlw	26
	banksel	SYSPAGESOLUTION_MAPPING_25
	movwf	SYSPAGESOLUTION_MAPPING_25,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_26
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_26,BANKED
	movlw	1
	banksel	SYSPAGESOLUTION_MAPPING_26
	movwf	SYSPAGESOLUTION_MAPPING_26,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_27
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_27,BANKED
	movlw	1
	banksel	SYSPAGESOLUTION_MAPPING_27
	movwf	SYSPAGESOLUTION_MAPPING_27,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_28
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_28,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_28
	clrf	SYSPAGESOLUTION_MAPPING_28,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_29
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_29,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_29
	clrf	SYSPAGESOLUTION_MAPPING_29,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_30
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_30,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_30
	clrf	SYSPAGESOLUTION_MAPPING_30,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_31
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_31,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_31
	clrf	SYSPAGESOLUTION_MAPPING_31,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_32
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_32,BANKED
	movlw	1
	banksel	SYSPAGESOLUTION_MAPPING_32
	movwf	SYSPAGESOLUTION_MAPPING_32,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_33
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_33,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_33
	clrf	SYSPAGESOLUTION_MAPPING_33,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_34
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_34,BANKED
	movlw	26
	banksel	SYSPAGESOLUTION_MAPPING_34
	movwf	SYSPAGESOLUTION_MAPPING_34,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_35
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_35,BANKED
	movlw	1
	banksel	SYSPAGESOLUTION_MAPPING_35
	movwf	SYSPAGESOLUTION_MAPPING_35,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_36
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_36,BANKED
	movlw	1
	banksel	SYSPAGESOLUTION_MAPPING_36
	movwf	SYSPAGESOLUTION_MAPPING_36,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_37
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_37,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_37
	clrf	SYSPAGESOLUTION_MAPPING_37,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_38
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_38,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_38
	clrf	SYSPAGESOLUTION_MAPPING_38,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_39
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_39,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_39
	clrf	SYSPAGESOLUTION_MAPPING_39,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_40
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_40,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_40
	clrf	SYSPAGESOLUTION_MAPPING_40,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_41
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_41,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_41
	clrf	SYSPAGESOLUTION_MAPPING_41,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_42
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_42,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_42
	clrf	SYSPAGESOLUTION_MAPPING_42,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_43
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_43,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_43
	clrf	SYSPAGESOLUTION_MAPPING_43,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_44
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_44,BANKED
	banksel	SYSPAGESOLUTION_MAPPING_44
	clrf	SYSPAGESOLUTION_MAPPING_44,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_45
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_45,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_45
	movwf	SYSPAGESOLUTION_MAPPING_45,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_46
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_46,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_46
	movwf	SYSPAGESOLUTION_MAPPING_46,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_47
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_47,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_47
	movwf	SYSPAGESOLUTION_MAPPING_47,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_48
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_48,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_48
	movwf	SYSPAGESOLUTION_MAPPING_48,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_49
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_49,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_49
	movwf	SYSPAGESOLUTION_MAPPING_49,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_50
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_50,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_50
	movwf	SYSPAGESOLUTION_MAPPING_50,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_51
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_51,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_51
	movwf	SYSPAGESOLUTION_MAPPING_51,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_52
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_52,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_52
	movwf	SYSPAGESOLUTION_MAPPING_52,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_53
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_53,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_53
	movwf	SYSPAGESOLUTION_MAPPING_53,BANKED
	banksel	SYSPAGESOLUTION_MAPPINGTYPE_54
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_54,BANKED
	movlw	32
	banksel	SYSPAGESOLUTION_MAPPING_54
	movwf	SYSPAGESOLUTION_MAPPING_54,BANKED
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_55,BANKED
	movlw	32
	movwf	SYSPAGESOLUTION_MAPPING_55,BANKED
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_56,BANKED
	movlw	32
	movwf	SYSPAGESOLUTION_MAPPING_56,BANKED
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_57,BANKED
	movlw	64
	movwf	SYSPAGESOLUTION_MAPPING_57,BANKED
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_58,BANKED
	movlw	33
	movwf	SYSPAGESOLUTION_MAPPING_58,BANKED
	clrf	SYSPAGESOLUTION_MAPPINGTYPE_59,BANKED
	movlw	40
	movwf	SYSPAGESOLUTION_MAPPING_59,BANKED
BASPROGRAMEND
	sleep
	bra	BASPROGRAMEND

;********************************************************************************

;Source: WIZ_Stack.h (1058)
FN_ARP_RESOLVE
;The chip finds the MAC when it sends: keep the address as slot 0 for UDP_Send
;WIZ_SlotIP1 = WizArIP1 : WIZ_SlotIP2 = WizArIP2 : WIZ_SlotIP3 = WizArIP3 : WIZ_SlotIP4 = WizArIP4
	movff	WIZARIP1,WIZ_SLOTIP1
;WIZ_SlotIP1 = WizArIP1 : WIZ_SlotIP2 = WizArIP2 : WIZ_SlotIP3 = WizArIP3 : WIZ_SlotIP4 = WizArIP4
	movff	WIZARIP2,WIZ_SLOTIP2
;WIZ_SlotIP1 = WizArIP1 : WIZ_SlotIP2 = WizArIP2 : WIZ_SlotIP3 = WizArIP3 : WIZ_SlotIP4 = WizArIP4
	movff	WIZARIP3,WIZ_SLOTIP3
;WIZ_SlotIP1 = WizArIP1 : WIZ_SlotIP2 = WizArIP2 : WIZ_SlotIP3 = WizArIP3 : WIZ_SlotIP4 = WizArIP4
	movff	WIZARIP4,WIZ_SLOTIP4
;ARP_Resolve = 0
	clrf	ARP_RESOLVE,ACCESS
	return

;********************************************************************************

;Source: WIZ_Stack.h (982)
ARP_SENDGRATUITOUS
;The chip announces nothing on request; kept so programs that call it build unchanged
	return

;********************************************************************************

;Source: ENC28J60_Console.h (126)
FN_CONSOLE_AVAILABLE
;Called by the main loop: 1 when a character has come in. TCP terminal: first sends waiting messages
;CONSOLE_Available = SerRx_Available
	call	FN_SERRX_AVAILABLE
	movff	SERRX_AVAILABLE,CONSOLE_AVAILABLE
	return

;********************************************************************************

;Source: ENC28J60_Console.h (112)
CONSOLE_CHAR
;HSerSend ConChar
	movff	CONCHAR,SERDATA
	goto	HSERSEND545

;********************************************************************************

;Source: ENC28J60_Console.h (105)
CONSOLE_CRLF
;Repeat ConLines
	movff	CONLINES,SysRepeatTemp4
	banksel	SYSREPEATTEMP4
	movf	SYSREPEATTEMP4,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	SysRepeatLoopEnd4
SysRepeatLoop4
;CONSOLE_Char 13
	movlw	13
	movwf	CONCHAR,ACCESS
	banksel	0
	rcall	CONSOLE_CHAR
;CONSOLE_Char 10
	movlw	10
	movwf	CONCHAR,ACCESS
	rcall	CONSOLE_CHAR
;End Repeat
	banksel	SYSREPEATTEMP4
	decfsz	SysRepeatTemp4,F,BANKED
	bra	SysRepeatLoop4
SysRepeatLoopEnd4
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Console.h (56)
CONSOLE_INIT
;SerRx_Init
	goto	SERRX_INIT

;********************************************************************************

;Source: ENC28J60_Console.h (82)
CONSOLE_NUMBER
;HSerPrint ConValue
	movff	CONVALUE,SERPRINTVAL
	movff	CONVALUE_H,SERPRINTVAL_H
	movff	CONVALUE_U,SERPRINTVAL_U
	movff	CONVALUE_E,SERPRINTVAL_E
	movlw	1
	movwf	COMPORT,ACCESS
	goto	HSERPRINT563

;********************************************************************************

;Source: ENC28J60_Console.h (70)
CONSOLE_PRINT
;HSerPrint ConText
	movff	SysCONTEXTHandler,SysPRINTDATAHandler
	movff	SysCONTEXTHandler_H,SysPRINTDATAHandler_H
	movlw	1
	movwf	COMPORT,ACCESS
	goto	HSERPRINT558

;********************************************************************************

;Source: ENC28J60_Console.h (138)
FN_CONSOLE_READ
;The next received character (waits for one)
;CONSOLE_Read = SerRx_Read
	call	FN_SERRX_READ
	movff	SERRX_READ,CONSOLE_READ
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (171)
DHCP_BIND
;Use the address in the ACK and start the lease
;Stat_DhcpAcks++
	banksel	STAT_DHCPACKS
	incf	STAT_DHCPACKS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPACKS_H,F,BANKED
;NET_SetIP DHCP_RxIP1, DHCP_RxIP2, DHCP_RxIP3, DHCP_RxIP4
	movff	DHCP_RXIP1,SETIP1
	movff	DHCP_RXIP2,SETIP2
	movff	DHCP_RXIP3,SETIP3
	movff	DHCP_RXIP4,SETIP4
	banksel	0
	call	NET_SETIP
;IP_SetMaskGateway DHCP_RxMask1, DHCP_RxMask2, DHCP_RxMask3, DHCP_RxMask4, DHCP_RxRouter1, DHCP_RxRouter2, DHCP_RxRouter3, DHCP_RxRouter4
	movff	DHCP_RXMASK1,SETMASK1
	movff	DHCP_RXMASK2,SETMASK2
	movff	DHCP_RXMASK3,SETMASK3
	movff	DHCP_RXMASK4,SETMASK4
	movff	DHCP_RXROUTER1,SETGW1
	movff	DHCP_RXROUTER2,SETGW2
	movff	DHCP_RXROUTER3,SETGW3
	movff	DHCP_RXROUTER4,SETGW4
	call	IP_SETMASKGATEWAY
;DHCP_Dns1 = DHCP_RxDns1 : DHCP_Dns2 = DHCP_RxDns2 : DHCP_Dns3 = DHCP_RxDns3 : DHCP_Dns4 = DHCP_RxDns4
	movff	DHCP_RXDNS1,DHCP_DNS1
;DHCP_Dns1 = DHCP_RxDns1 : DHCP_Dns2 = DHCP_RxDns2 : DHCP_Dns3 = DHCP_RxDns3 : DHCP_Dns4 = DHCP_RxDns4
	movff	DHCP_RXDNS2,DHCP_DNS2
;DHCP_Dns1 = DHCP_RxDns1 : DHCP_Dns2 = DHCP_RxDns2 : DHCP_Dns3 = DHCP_RxDns3 : DHCP_Dns4 = DHCP_RxDns4
	movff	DHCP_RXDNS3,DHCP_DNS3
;DHCP_Dns1 = DHCP_RxDns1 : DHCP_Dns2 = DHCP_RxDns2 : DHCP_Dns3 = DHCP_RxDns3 : DHCP_Dns4 = DHCP_RxDns4
	movff	DHCP_RXDNS4,DHCP_DNS4
;DHCP_LeaseTime = DHCP_RxLease
	movff	DHCP_RXLEASE,DHCP_LEASETIME
	movff	DHCP_RXLEASE_H,DHCP_LEASETIME_H
	movff	DHCP_RXLEASE_U,DHCP_LEASETIME_U
	movff	DHCP_RXLEASE_E,DHCP_LEASETIME_E
;No lease time given: renew every hour
;If DHCP_LeaseTime = 0 Then DHCP_LeaseTime = 7200
	movff	DHCP_LEASETIME,SysLONGTempA
	movff	DHCP_LEASETIME_H,SysLONGTempA_H
	movff	DHCP_LEASETIME_U,SysLONGTempA_U
	movff	DHCP_LEASETIME_E,SysLONGTempA_E
	clrf	SysLONGTempB,ACCESS
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSCOMPEQUAL32
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF244
;If DHCP_LeaseTime = 0 Then DHCP_LeaseTime = 7200
	movlw	32
	movwf	DHCP_LEASETIME,ACCESS
	movlw	28
	movwf	DHCP_LEASETIME_H,ACCESS
	clrf	DHCP_LEASETIME_U,ACCESS
	clrf	DHCP_LEASETIME_E,ACCESS
;If DHCP_LeaseTime = 0 Then DHCP_LeaseTime = 7200
ENDIF244
;DHCP_Elapsed = 0
	clrf	DHCP_ELAPSED,ACCESS
	clrf	DHCP_ELAPSED_H,ACCESS
	clrf	DHCP_ELAPSED_U,ACCESS
	clrf	DHCP_ELAPSED_E,ACCESS
;DHCP_RetryCountdown = 0
	clrf	DHCP_RETRYCOUNTDOWN,ACCESS
;DHCP_Bound = 1
	movlw	1
	movwf	DHCP_BOUND,ACCESS
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (115)
DHCP_INIT
;RAM is not cleared at reset
;DHCP_Xid = 0
	banksel	DHCP_XID
	clrf	DHCP_XID,BANKED
	clrf	DHCP_XID_H,BANKED
	clrf	DHCP_XID_U,BANKED
	clrf	DHCP_XID_E,BANKED
;DHCP_Bound = 0
	clrf	DHCP_BOUND,ACCESS
;DHCP_LeaseTime = 0
	clrf	DHCP_LEASETIME,ACCESS
	clrf	DHCP_LEASETIME_H,ACCESS
	clrf	DHCP_LEASETIME_U,ACCESS
	clrf	DHCP_LEASETIME_E,ACCESS
;DHCP_Elapsed = 0
	clrf	DHCP_ELAPSED,ACCESS
	clrf	DHCP_ELAPSED_H,ACCESS
	clrf	DHCP_ELAPSED_U,ACCESS
	clrf	DHCP_ELAPSED_E,ACCESS
;DHCP_RetryCountdown = 0
	clrf	DHCP_RETRYCOUNTDOWN,ACCESS
;DHCP_Answered = 0
	clrf	DHCP_ANSWERED,ACCESS
;DHCP_Dns1 = 0 : DHCP_Dns2 = 0 : DHCP_Dns3 = 0 : DHCP_Dns4 = 0
	clrf	DHCP_DNS1,ACCESS
;DHCP_Dns1 = 0 : DHCP_Dns2 = 0 : DHCP_Dns3 = 0 : DHCP_Dns4 = 0
	clrf	DHCP_DNS2,ACCESS
;DHCP_Dns1 = 0 : DHCP_Dns2 = 0 : DHCP_Dns3 = 0 : DHCP_Dns4 = 0
	clrf	DHCP_DNS3,ACCESS
;DHCP_Dns1 = 0 : DHCP_Dns2 = 0 : DHCP_Dns3 = 0 : DHCP_Dns4 = 0
	clrf	DHCP_DNS4,ACCESS
;Stat_DhcpSent = 0
	banksel	STAT_DHCPSENT
	clrf	STAT_DHCPSENT,BANKED
	clrf	STAT_DHCPSENT_H,BANKED
;Stat_DhcpOffers = 0
	banksel	STAT_DHCPOFFERS
	clrf	STAT_DHCPOFFERS,BANKED
	banksel	STAT_DHCPOFFERS_H
	clrf	STAT_DHCPOFFERS_H,BANKED
;Stat_DhcpAcks = 0
	banksel	STAT_DHCPACKS
	clrf	STAT_DHCPACKS,BANKED
	clrf	STAT_DHCPACKS_H,BANKED
;Stat_DhcpNaks = 0
	clrf	STAT_DHCPNAKS,BANKED
	clrf	STAT_DHCPNAKS_H,BANKED
;Stat_DhcpBad = 0
	clrf	STAT_DHCPBAD,BANKED
	clrf	STAT_DHCPBAD_H,BANKED
;Stat_DhcpTimeouts = 0
	banksel	STAT_DHCPTIMEOUTS
	clrf	STAT_DHCPTIMEOUTS,BANKED
	clrf	STAT_DHCPTIMEOUTS_H,BANKED
;Stat_DhcpRenewals = 0
	clrf	STAT_DHCPRENEWALS,BANKED
	clrf	STAT_DHCPRENEWALS_H,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (446)
DHCP_PRINTSTATS
;CONSOLE_Print "DHCP sent " : CONSOLE_Number Stat_DhcpSent
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable138
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable138
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable138
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "DHCP sent " : CONSOLE_Number Stat_DhcpSent
	movff	STAT_DHCPSENT,CONVALUE
	movff	STAT_DHCPSENT_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_Print "  offers " : CONSOLE_Number Stat_DhcpOffers
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable139
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable139
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable139
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "  offers " : CONSOLE_Number Stat_DhcpOffers
	movff	STAT_DHCPOFFERS,CONVALUE
	movff	STAT_DHCPOFFERS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_Print "  acks " : CONSOLE_Number Stat_DhcpAcks
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable140
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable140
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable140
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "  acks " : CONSOLE_Number Stat_DhcpAcks
	movff	STAT_DHCPACKS,CONVALUE
	movff	STAT_DHCPACKS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_Print "  naks " : CONSOLE_Number Stat_DhcpNaks
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable141
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable141
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable141
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "  naks " : CONSOLE_Number Stat_DhcpNaks
	movff	STAT_DHCPNAKS,CONVALUE
	movff	STAT_DHCPNAKS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_Print "  renewals " : CONSOLE_Number Stat_DhcpRenewals
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable142
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable142
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable142
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "  renewals " : CONSOLE_Number Stat_DhcpRenewals
	movff	STAT_DHCPRENEWALS,CONVALUE
	movff	STAT_DHCPRENEWALS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_Print "  bad " : CONSOLE_Number Stat_DhcpBad
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable143
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable143
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable143
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "  bad " : CONSOLE_Number Stat_DhcpBad
	movff	STAT_DHCPBAD,CONVALUE
	movff	STAT_DHCPBAD_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_Print "  timeouts " : CONSOLE_Number Stat_DhcpTimeouts
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable144
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable144
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable144
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	rcall	CONSOLE_PRINT
;CONSOLE_Print "  timeouts " : CONSOLE_Number Stat_DhcpTimeouts
	movff	STAT_DHCPTIMEOUTS,CONVALUE
	movff	STAT_DHCPTIMEOUTS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	rcall	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	bra	CONSOLE_CRLF

;********************************************************************************

;Source: ENC28J60_DHCP.h (346)
DHCP_PROCESSREPLY
;A datagram from port 67 to port 68 is in EthFrame, UDP_SegLength bytes long
;Dim DhcpOpt, DhcpOptLen As Byte
;Dim DhcpIndex, DhcpEnd As Word
;BOOTREPLY with the options' magic cookie, our transaction and our MAC
;If UDP_SegLength < UDP_HEADER_LENGTH + 240 Or EthFrame(DHCPO_OP) <> 2 Then
	movff	UDP_SEGLENGTH,SysWORDTempA
	movff	UDP_SEGLENGTH_H,SysWORDTempA_H
	movlw	248
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	movff	SysByteTempX,SysTemp3
	movffl	SYSETHFRAME_42,SysBYTETempA
	movlw	2
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF266
;Stat_DhcpBad++
	banksel	STAT_DHCPBAD
	incf	STAT_DHCPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF266
;If EthFrame(DHCPO_MAGIC) <> 99 Or EthFrame(DHCPO_MAGIC + 1) <> 130 Or EthFrame(DHCPO_MAGIC + 2) <> 83 Or EthFrame(DHCPO_MAGIC + 3) <> 99 Then
	lfsr	0,ETHFRAME
	movlw	22
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	1
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movlw	22
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	1
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	movlw	22
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	1
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	movffl	SYSETHFRAME_278,SysBYTETempA
	movlw	99
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp1,SysBYTETempA
	movlw	130
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp4
	movff	SysArrayTemp2,SysBYTETempA
	movlw	83
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp1
	movff	SysArrayTemp3,SysBYTETempA
	movlw	99
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysTemp4,W,BANKED
	movwf	SysTemp2,BANKED
	iorwf	SysTemp1,W,BANKED
	movwf	SysTemp3,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF267
;Stat_DhcpBad++
	banksel	STAT_DHCPBAD
	incf	STAT_DHCPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF267
;If EthFrame(DHCPO_XID) <> DHCP_Xid_E Or EthFrame(DHCPO_XID + 1) <> DHCP_Xid_U Or EthFrame(DHCPO_XID + 2) <> DHCP_Xid_H Or EthFrame(DHCPO_XID + 3) <> [byte]DHCP_Xid Then
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	movffl	SYSETHFRAME_46,SysBYTETempA
	movff	DHCP_XID_E,SysBYTETempB
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp1,SysBYTETempA
	movff	DHCP_XID_U,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp4
	movff	SysArrayTemp2,SysBYTETempA
	movff	DHCP_XID_H,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp1
	movff	SysArrayTemp3,SysBYTETempA
	movff	DHCP_XID,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysTemp4,W,BANKED
	movwf	SysTemp2,BANKED
	iorwf	SysTemp1,W,BANKED
	movwf	SysTemp3,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF268
;Stat_DhcpBad++
	banksel	STAT_DHCPBAD
	incf	STAT_DHCPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF268
;If FrameIsMyMAC(DHCPO_CHADDR) = 0 Then
	movlw	70
	banksel	OFFSET
	movwf	OFFSET,BANKED
	banksel	0
	call	FN_FRAMEISMYMAC
	banksel	FRAMEISMYMAC
	movf	FRAMEISMYMAC,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF269
;Stat_DhcpBad++
	banksel	STAT_DHCPBAD
	incf	STAT_DHCPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF269
;DHCP_RxIP1 = EthFrame(DHCPO_YIADDR) : DHCP_RxIP2 = EthFrame(DHCPO_YIADDR + 1)
	movffl	SYSETHFRAME_58,DHCP_RXIP1
;DHCP_RxIP1 = EthFrame(DHCPO_YIADDR) : DHCP_RxIP2 = EthFrame(DHCPO_YIADDR + 1)
	lfsr	0,ETHFRAME
	movlw	58
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXIP2
;DHCP_RxIP3 = EthFrame(DHCPO_YIADDR + 2) : DHCP_RxIP4 = EthFrame(DHCPO_YIADDR + 3)
	lfsr	0,ETHFRAME
	movlw	58
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXIP3
;DHCP_RxIP3 = EthFrame(DHCPO_YIADDR + 2) : DHCP_RxIP4 = EthFrame(DHCPO_YIADDR + 3)
	lfsr	0,ETHFRAME
	movlw	58
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXIP4
;DHCP_RxType = 0
	clrf	DHCP_RXTYPE,ACCESS
;DHCP_RxLease = 0
	clrf	DHCP_RXLEASE,ACCESS
	clrf	DHCP_RXLEASE_H,ACCESS
	clrf	DHCP_RXLEASE_U,ACCESS
	clrf	DHCP_RXLEASE_E,ACCESS
;DHCP_RxMask1 = 0 : DHCP_RxMask2 = 0 : DHCP_RxMask3 = 0 : DHCP_RxMask4 = 0
	clrf	DHCP_RXMASK1,ACCESS
;DHCP_RxMask1 = 0 : DHCP_RxMask2 = 0 : DHCP_RxMask3 = 0 : DHCP_RxMask4 = 0
	clrf	DHCP_RXMASK2,ACCESS
;DHCP_RxMask1 = 0 : DHCP_RxMask2 = 0 : DHCP_RxMask3 = 0 : DHCP_RxMask4 = 0
	clrf	DHCP_RXMASK3,ACCESS
;DHCP_RxMask1 = 0 : DHCP_RxMask2 = 0 : DHCP_RxMask3 = 0 : DHCP_RxMask4 = 0
	clrf	DHCP_RXMASK4,ACCESS
;DHCP_RxRouter1 = 0 : DHCP_RxRouter2 = 0 : DHCP_RxRouter3 = 0 : DHCP_RxRouter4 = 0
	clrf	DHCP_RXROUTER1,ACCESS
;DHCP_RxRouter1 = 0 : DHCP_RxRouter2 = 0 : DHCP_RxRouter3 = 0 : DHCP_RxRouter4 = 0
	clrf	DHCP_RXROUTER2,ACCESS
;DHCP_RxRouter1 = 0 : DHCP_RxRouter2 = 0 : DHCP_RxRouter3 = 0 : DHCP_RxRouter4 = 0
	clrf	DHCP_RXROUTER3,ACCESS
;DHCP_RxRouter1 = 0 : DHCP_RxRouter2 = 0 : DHCP_RxRouter3 = 0 : DHCP_RxRouter4 = 0
	clrf	DHCP_RXROUTER4,ACCESS
;DHCP_RxServer1 = 0 : DHCP_RxServer2 = 0 : DHCP_RxServer3 = 0 : DHCP_RxServer4 = 0
	clrf	DHCP_RXSERVER1,ACCESS
;DHCP_RxServer1 = 0 : DHCP_RxServer2 = 0 : DHCP_RxServer3 = 0 : DHCP_RxServer4 = 0
	clrf	DHCP_RXSERVER2,ACCESS
;DHCP_RxServer1 = 0 : DHCP_RxServer2 = 0 : DHCP_RxServer3 = 0 : DHCP_RxServer4 = 0
	clrf	DHCP_RXSERVER3,ACCESS
;DHCP_RxServer1 = 0 : DHCP_RxServer2 = 0 : DHCP_RxServer3 = 0 : DHCP_RxServer4 = 0
	clrf	DHCP_RXSERVER4,ACCESS
;DHCP_RxDns1 = 0 : DHCP_RxDns2 = 0 : DHCP_RxDns3 = 0 : DHCP_RxDns4 = 0
	clrf	DHCP_RXDNS1,ACCESS
;DHCP_RxDns1 = 0 : DHCP_RxDns2 = 0 : DHCP_RxDns3 = 0 : DHCP_RxDns4 = 0
	clrf	DHCP_RXDNS2,ACCESS
;DHCP_RxDns1 = 0 : DHCP_RxDns2 = 0 : DHCP_RxDns3 = 0 : DHCP_RxDns4 = 0
	clrf	DHCP_RXDNS3,ACCESS
;DHCP_RxDns1 = 0 : DHCP_RxDns2 = 0 : DHCP_RxDns3 = 0 : DHCP_RxDns4 = 0
	clrf	DHCP_RXDNS4,ACCESS
;Options: code, length, value; 0 is padding, 255 the end. Never read past the datagram or the frame buffer
;DhcpEnd = UDP_SRCPORT + UDP_SegLength
	movlw	34
	addwf	UDP_SEGLENGTH,W,BANKED
	movwf	DHCPEND,ACCESS
	movlw	0
	addwfc	UDP_SEGLENGTH_H,W,BANKED
	movwf	DHCPEND_H,ACCESS
;If DhcpEnd > ETH_BUFFER_SIZE Then DhcpEnd = ETH_BUFFER_SIZE
	movff	DHCPEND,SysWORDTempB
	movff	DHCPEND_H,SysWORDTempB_H
	movlw	88
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF270
;If DhcpEnd > ETH_BUFFER_SIZE Then DhcpEnd = ETH_BUFFER_SIZE
	movlw	88
	movwf	DHCPEND,ACCESS
	movlw	2
	movwf	DHCPEND_H,ACCESS
;If DhcpEnd > ETH_BUFFER_SIZE Then DhcpEnd = ETH_BUFFER_SIZE
ENDIF270
;DhcpIndex = DHCPO_OPTIONS
	movlw	26
	movwf	DHCPINDEX,ACCESS
	movlw	1
	movwf	DHCPINDEX_H,ACCESS
;Do While DhcpIndex < DhcpEnd
SysDoLoop_S12
	movff	dhcpindex,SysWORDTempA
	movff	dhcpindex_H,SysWORDTempA_H
	movff	dhcpend,SysWORDTempB
	movff	dhcpend_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E12
;DhcpOpt = EthFrame(DhcpIndex)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCPOPT
;If DhcpOpt = 255 Then Exit Do
	incf	DHCPOPT,W,ACCESS
	btfsc	STATUS, Z,ACCESS
;If DhcpOpt = 255 Then Exit Do
	bra	SysDoLoop_E12
;If DhcpOpt = 255 Then Exit Do
;If DhcpOpt = 0 Then
	movf	DHCPOPT,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ELSE272_1
;DhcpIndex++
	incf	DHCPINDEX,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	incf	DHCPINDEX_H,F,ACCESS
;Else
	bra	ENDIF272
ELSE272_1
;If DhcpIndex + 1 >= DhcpEnd Then Exit Do
	movlw	1
	addwf	DHCPINDEX,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	DHCPINDEX_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempA
	movff	SysTemp2_H,SysWORDTempA_H
	movff	DHCPEND,SysWORDTempB
	movff	DHCPEND_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If DhcpIndex + 1 >= DhcpEnd Then Exit Do
	bra	SysDoLoop_E12
;If DhcpIndex + 1 >= DhcpEnd Then Exit Do
;DhcpOptLen = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCPOPTLEN
;If DhcpIndex + 2 + DhcpOptLen > DhcpEnd Then Exit Do
	movlw	2
	addwf	DHCPINDEX,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	DHCPINDEX_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movf	DHCPOPTLEN,W,ACCESS
	addwf	SysTemp2,W,BANKED
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SysWORDTempB
	movff	SysTemp1_H,SysWORDTempB_H
	movff	DHCPEND,SysWORDTempA
	movff	DHCPEND_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
;If DhcpIndex + 2 + DhcpOptLen > DhcpEnd Then Exit Do
	bra	SysDoLoop_E12
;If DhcpIndex + 2 + DhcpOptLen > DhcpEnd Then Exit Do
;DhcpIndex = DhcpIndex + 2
	movlw	2
	addwf	DHCPINDEX,F,ACCESS
	movlw	0
	addwfc	DHCPINDEX_H,F,ACCESS
;Select Case DhcpOpt
;Case 53
SysSelect3Case1
	movlw	53
	subwf	DHCPOPT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect3Case2
;DHCP_RxType = EthFrame(DhcpIndex)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCP_RXTYPE
;Case 1
	bra	SysSelectEnd3
SysSelect3Case2
	decf	DHCPOPT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect3Case3
;If DhcpOptLen >= 4 Then
	movlw	4
	subwf	DHCPOPTLEN,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	ENDIF276
;DHCP_RxMask1 = EthFrame(DhcpIndex) : DHCP_RxMask2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCP_RXMASK1
;DHCP_RxMask1 = EthFrame(DhcpIndex) : DHCP_RxMask2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXMASK2
;DHCP_RxMask3 = EthFrame(DhcpIndex + 2) : DHCP_RxMask4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXMASK3
;DHCP_RxMask3 = EthFrame(DhcpIndex + 2) : DHCP_RxMask4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXMASK4
;End If
ENDIF276
;Case 3
	bra	SysSelectEnd3
SysSelect3Case3
	movlw	3
	subwf	DHCPOPT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect3Case4
;The first router
;If DhcpOptLen >= 4 Then
	movlw	4
	subwf	DHCPOPTLEN,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	ENDIF277
;DHCP_RxRouter1 = EthFrame(DhcpIndex) : DHCP_RxRouter2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCP_RXROUTER1
;DHCP_RxRouter1 = EthFrame(DhcpIndex) : DHCP_RxRouter2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXROUTER2
;DHCP_RxRouter3 = EthFrame(DhcpIndex + 2) : DHCP_RxRouter4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXROUTER3
;DHCP_RxRouter3 = EthFrame(DhcpIndex + 2) : DHCP_RxRouter4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXROUTER4
;End If
ENDIF277
;Case 6
	bra	SysSelectEnd3
SysSelect3Case4
	movlw	6
	subwf	DHCPOPT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect3Case5
;The first DNS server
;If DhcpOptLen >= 4 Then
	movlw	4
	subwf	DHCPOPTLEN,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	ENDIF278
;DHCP_RxDns1 = EthFrame(DhcpIndex) : DHCP_RxDns2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCP_RXDNS1
;DHCP_RxDns1 = EthFrame(DhcpIndex) : DHCP_RxDns2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXDNS2
;DHCP_RxDns3 = EthFrame(DhcpIndex + 2) : DHCP_RxDns4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXDNS3
;DHCP_RxDns3 = EthFrame(DhcpIndex + 2) : DHCP_RxDns4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXDNS4
;End If
ENDIF278
;Case 51
	bra	SysSelectEnd3
SysSelect3Case5
	movlw	51
	subwf	DHCPOPT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect3Case6
;If DhcpOptLen >= 4 Then
	movlw	4
	subwf	DHCPOPTLEN,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	ENDIF279
;DHCP_RxLease_E = EthFrame(DhcpIndex) : DHCP_RxLease_U = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCP_RXLEASE_E
;DHCP_RxLease_E = EthFrame(DhcpIndex) : DHCP_RxLease_U = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXLEASE_U
;DHCP_RxLease_H = EthFrame(DhcpIndex + 2) : [byte]DHCP_RxLease = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXLEASE_H
;DHCP_RxLease_H = EthFrame(DhcpIndex + 2) : [byte]DHCP_RxLease = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXLEASE
;End If
ENDIF279
;Case 54
	bra	SysSelectEnd3
SysSelect3Case6
	movlw	54
	subwf	DHCPOPT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelectEnd3
;If DhcpOptLen >= 4 Then
	movlw	4
	subwf	DHCPOPTLEN,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	ENDIF280
;DHCP_RxServer1 = EthFrame(DhcpIndex) : DHCP_RxServer2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DHCP_RXSERVER1
;DHCP_RxServer1 = EthFrame(DhcpIndex) : DHCP_RxServer2 = EthFrame(DhcpIndex + 1)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXSERVER2
;DHCP_RxServer3 = EthFrame(DhcpIndex + 2) : DHCP_RxServer4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXSERVER3
;DHCP_RxServer3 = EthFrame(DhcpIndex + 2) : DHCP_RxServer4 = EthFrame(DhcpIndex + 3)
	lfsr	0,ETHFRAME
	movf	DHCPINDEX,W,ACCESS
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	DHCPINDEX_H,W,ACCESS
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCP_RXSERVER4
;End If
ENDIF280
;End Select
SysSelectEnd3
;DhcpIndex = DhcpIndex + DhcpOptLen
	movf	DHCPOPTLEN,W,ACCESS
	addwf	DHCPINDEX,F,ACCESS
	movlw	0
	addwfc	DHCPINDEX_H,F,ACCESS
;End If
ENDIF272
;Loop
	bra	SysDoLoop_S12
SysDoLoop_E12
;If DHCP_RxType = 0 Then
	movf	DHCP_RXTYPE,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF273
;Stat_DhcpBad++
	banksel	STAT_DHCPBAD
	incf	STAT_DHCPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF273
;DHCP_Answered = 1
	movlw	1
	movwf	DHCP_ANSWERED,ACCESS
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (328)
DHCP_PUTBYTE
;Next option byte; the options stop before the end of the 300-byte message
;If DHCP_Pos < UDP_DATA + DHCP_MESSAGE_LENGTH Then
	movff	DHCP_POS,SysWORDTempA
	movff	DHCP_POS_H,SysWORDTempA_H
	movlw	86
	movwf	SysWORDTempB,ACCESS
	movlw	1
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF263
;EthFrame(DHCP_Pos) = DhcpByte
	lfsr	0,ETHFRAME
	movf	DHCP_POS,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCP_POS_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	movff	DHCPBYTE,INDF0
;DHCP_Pos++
	incf	DHCP_POS,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_POS_H,F,ACCESS
;End If
ENDIF263
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (336)
DHCP_PUTHOSTNAME
;Option 12, host name
;Dim DhcpNameIndex As Byte
;DHCP_PutByte 12
	movlw	12
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte Len(DhcpName)
	movff	SysDHCPNAMEHandler,SysLENTEMPHandler
	movff	SysDHCPNAMEHandler_H,SysLENTEMPHandler_H
	call	FN_LEN
	movff	LEN,DHCPBYTE
	rcall	DHCP_PUTBYTE
;For DhcpNameIndex = 1 To Len(DhcpName)
	movff	SysDHCPNAMEHandler,SysLENTEMPHandler
	movff	SysDHCPNAMEHandler_H,SysLENTEMPHandler_H
	call	FN_LEN
;Legacy method
	clrf	DHCPNAMEINDEX,ACCESS
	movlw	1
	banksel	LEN
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd25
SysForLoop25
	incf	DHCPNAMEINDEX,F,ACCESS
;DHCP_PutByte DhcpName(DhcpNameIndex)
	movf	DHCPNAMEINDEX,W,ACCESS
	banksel	SYSDHCPNAMEHANDLER
	addwf	SysDHCPNAMEHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysDHCPNAMEHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DHCPBYTE
	banksel	0
	rcall	DHCP_PUTBYTE
;Next
	banksel	LEN
	movf	LEN,W,BANKED
	subwf	DHCPNAMEINDEX,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	SysForLoop25
SysForLoopEnd25
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (187)
FN_DHCP_RENEW
;RENEWING: unicast REQUEST to the server that granted the lease, our address in ciaddr. Returns 1 on ACK
;DHCP_Renew = 0
	clrf	DHCP_RENEW,ACCESS
;If DHCP_Bound = 0 Then Exit Function
	movf	DHCP_BOUND,F,ACCESS
	btfsc	STATUS, Z,ACCESS
;If DHCP_Bound = 0 Then Exit Function
	return
;If DHCP_Bound = 0 Then Exit Function
;DHCP_Xid++
	banksel	DHCP_XID
	incf	DHCP_XID,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_XID_H,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_XID_U,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_XID_E,F,BANKED
;DHCP_SendMessage DHCP_REQUEST, 1
	movlw	3
	movwf	DHCPTYPE,ACCESS
	movlw	1
	movwf	DHCPUNICAST,ACCESS
	banksel	0
	rcall	DHCP_SENDMESSAGE
;If DHCP_WaitFor(DHCP_ACK) Then
	movlw	5
	movwf	DHCPWANTED,ACCESS
	rcall	FN_DHCP_WAITFOR
	banksel	DHCP_WAITFOR
	movf	DHCP_WAITFOR,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF246
;DHCP_Bind
	banksel	0
	call	DHCP_BIND
;Stat_DhcpRenewals++
	banksel	STAT_DHCPRENEWALS
	incf	STAT_DHCPRENEWALS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPRENEWALS_H,F,BANKED
;DHCP_Renew = 1
	movlw	1
	movwf	DHCP_RENEW,ACCESS
;End If
ENDIF246
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (259)
DHCP_SENDMESSAGE
;Build and send a DISCOVER or REQUEST. DhcpUnicast = 1: renewal to the server, from our address
;Dim DhcpIndex, DhcpSlot As Byte
;A unicast renewal needs the next hop's MAC first (resolving uses EthFrame)
;If DhcpUnicast = 1 Then
	decf	DHCPUNICAST,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF255
;DhcpSlot = IP_ResolveNextHop(DHCP_Server1, DHCP_Server2, DHCP_Server3, DHCP_Server4)
	movff	DHCP_SERVER1,NEXTHOP1
	movff	DHCP_SERVER2,NEXTHOP2
	movff	DHCP_SERVER3,NEXTHOP3
	movff	DHCP_SERVER4,NEXTHOP4
	call	FN_IP_RESOLVENEXTHOP
	movff	IP_RESOLVENEXTHOP,DHCPSLOT
;If DhcpSlot = ARP_NOT_FOUND Then Exit Sub
	incf	DHCPSLOT,W,ACCESS
	btfsc	STATUS, Z,ACCESS
;If DhcpSlot = ARP_NOT_FOUND Then Exit Sub
	return
;If DhcpSlot = ARP_NOT_FOUND Then Exit Sub
;End If
ENDIF255
;For DHCP_Pos = UDP_DATA To UDP_DATA + DHCP_MESSAGE_LENGTH - 1
;Legacy method
	movlw	41
	movwf	DHCP_POS,ACCESS
	clrf	DHCP_POS_H,ACCESS
SysForLoop24
	incf	DHCP_POS,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_POS_H,F,ACCESS
;EthFrame(DHCP_Pos) = 0
	lfsr	0,ETHFRAME
	movf	DHCP_POS,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movf	DHCP_POS_H,W,ACCESS
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;Next
	movff	DHCP_POS,SysWORDTempA
	movff	DHCP_POS_H,SysWORDTempA_H
	movlw	85
	movwf	SysWORDTempB,ACCESS
	movlw	1
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop24
SysForLoopEnd24
;EthFrame(DHCPO_OP) = 1                      // BOOTREQUEST
	movlw	1
	banksel	SYSETHFRAME_42
	movwf	SYSETHFRAME_42,BANKED
;EthFrame(DHCPO_HTYPE) = 1                   // Ethernet
	movlw	1
	movwf	SYSETHFRAME_43,BANKED
;EthFrame(DHCPO_HLEN) = 6
	movlw	6
	movwf	SYSETHFRAME_44,BANKED
;EthFrame(DHCPO_XID) = DHCP_Xid_E
	movffl	DHCP_XID_E,SYSETHFRAME_46
;EthFrame(DHCPO_XID + 1) = DHCP_Xid_U
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	DHCP_XID_U,INDF0
;EthFrame(DHCPO_XID + 2) = DHCP_Xid_H
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	DHCP_XID_H,INDF0
;EthFrame(DHCPO_XID + 3) = [byte]DHCP_Xid
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	DHCP_XID,INDF0
;If DhcpUnicast = 1 Then
	decf	DHCPUNICAST,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ELSE258_1
;EthFrame(DHCPO_CIADDR) = Net_IP1 : EthFrame(DHCPO_CIADDR + 1) = Net_IP2 : EthFrame(DHCPO_CIADDR + 2) = Net_IP3 : EthFrame(DHCPO_CIADDR + 3) = Net_IP4
	movffl	NET_IP1,SYSETHFRAME_54
;EthFrame(DHCPO_CIADDR) = Net_IP1 : EthFrame(DHCPO_CIADDR + 1) = Net_IP2 : EthFrame(DHCPO_CIADDR + 2) = Net_IP3 : EthFrame(DHCPO_CIADDR + 3) = Net_IP4
	lfsr	0,ETHFRAME
	movlw	54
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	NET_IP2,INDF0
;EthFrame(DHCPO_CIADDR) = Net_IP1 : EthFrame(DHCPO_CIADDR + 1) = Net_IP2 : EthFrame(DHCPO_CIADDR + 2) = Net_IP3 : EthFrame(DHCPO_CIADDR + 3) = Net_IP4
	lfsr	0,ETHFRAME
	movlw	54
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	NET_IP3,INDF0
;EthFrame(DHCPO_CIADDR) = Net_IP1 : EthFrame(DHCPO_CIADDR + 1) = Net_IP2 : EthFrame(DHCPO_CIADDR + 2) = Net_IP3 : EthFrame(DHCPO_CIADDR + 3) = Net_IP4
	lfsr	0,ETHFRAME
	movlw	54
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	NET_IP4,INDF0
;Else
	bra	ENDIF258
ELSE258_1
;Broadcast flag: the server answers to 255.255.255.255, which we receive before we have an address
;EthFrame(DHCPO_FLAGS) = 0x80
	movlw	128
	banksel	SYSETHFRAME_52
	movwf	SYSETHFRAME_52,BANKED
;End If
ENDIF258
;EthFrame(DHCPO_CHADDR) = MY_MAC1 : EthFrame(DHCPO_CHADDR + 1) = MY_MAC2 : EthFrame(DHCPO_CHADDR + 2) = MY_MAC3
	banksel	SYSETHFRAME_70
	clrf	SYSETHFRAME_70,BANKED
;EthFrame(DHCPO_CHADDR) = MY_MAC1 : EthFrame(DHCPO_CHADDR + 1) = MY_MAC2 : EthFrame(DHCPO_CHADDR + 2) = MY_MAC3
	lfsr	0,ETHFRAME
	movlw	70
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	30
	movwf	INDF0,ACCESS
;EthFrame(DHCPO_CHADDR) = MY_MAC1 : EthFrame(DHCPO_CHADDR + 1) = MY_MAC2 : EthFrame(DHCPO_CHADDR + 2) = MY_MAC3
	lfsr	0,ETHFRAME
	movlw	70
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	192
	movwf	INDF0,ACCESS
;EthFrame(DHCPO_CHADDR + 3) = MY_MAC4 : EthFrame(DHCPO_CHADDR + 4) = MY_MAC5 : EthFrame(DHCPO_CHADDR + 5) = MY_MAC6
	lfsr	0,ETHFRAME
	movlw	70
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(DHCPO_CHADDR + 3) = MY_MAC4 : EthFrame(DHCPO_CHADDR + 4) = MY_MAC5 : EthFrame(DHCPO_CHADDR + 5) = MY_MAC6
	lfsr	0,ETHFRAME
	movlw	70
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	4
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(DHCPO_CHADDR + 3) = MY_MAC4 : EthFrame(DHCPO_CHADDR + 4) = MY_MAC5 : EthFrame(DHCPO_CHADDR + 5) = MY_MAC6
	lfsr	0,ETHFRAME
	movlw	70
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	5
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	8
	movwf	INDF0,ACCESS
;EthFrame(DHCPO_MAGIC) = 99 : EthFrame(DHCPO_MAGIC + 1) = 130 : EthFrame(DHCPO_MAGIC + 2) = 83 : EthFrame(DHCPO_MAGIC + 3) = 99
	movlw	99
	banksel	SYSETHFRAME_278
	movwf	SYSETHFRAME_278,BANKED
;EthFrame(DHCPO_MAGIC) = 99 : EthFrame(DHCPO_MAGIC + 1) = 130 : EthFrame(DHCPO_MAGIC + 2) = 83 : EthFrame(DHCPO_MAGIC + 3) = 99
	lfsr	0,ETHFRAME
	movlw	22
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	1
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	130
	movwf	INDF0,ACCESS
;EthFrame(DHCPO_MAGIC) = 99 : EthFrame(DHCPO_MAGIC + 1) = 130 : EthFrame(DHCPO_MAGIC + 2) = 83 : EthFrame(DHCPO_MAGIC + 3) = 99
	lfsr	0,ETHFRAME
	movlw	22
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	1
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	83
	movwf	INDF0,ACCESS
;EthFrame(DHCPO_MAGIC) = 99 : EthFrame(DHCPO_MAGIC + 1) = 130 : EthFrame(DHCPO_MAGIC + 2) = 83 : EthFrame(DHCPO_MAGIC + 3) = 99
	lfsr	0,ETHFRAME
	movlw	22
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	1
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	99
	movwf	INDF0,ACCESS
;Options
;DHCP_Pos = DHCPO_OPTIONS
	movlw	26
	movwf	DHCP_POS,ACCESS
	movlw	1
	movwf	DHCP_POS_H,ACCESS
;DHCP_PutByte 53 : DHCP_PutByte 1 : DHCP_PutByte DhcpType
	movlw	53
	movwf	DHCPBYTE,ACCESS
	banksel	0
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 53 : DHCP_PutByte 1 : DHCP_PutByte DhcpType
	movlw	1
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 53 : DHCP_PutByte 1 : DHCP_PutByte DhcpType
	movff	DHCPTYPE,DHCPBYTE
	rcall	DHCP_PUTBYTE
;Client identifier: type 1 (Ethernet) and the MAC
;DHCP_PutByte 61 : DHCP_PutByte 7 : DHCP_PutByte 1
	movlw	61
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 61 : DHCP_PutByte 7 : DHCP_PutByte 1
	movlw	7
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 61 : DHCP_PutByte 7 : DHCP_PutByte 1
	movlw	1
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte MY_MAC1 : DHCP_PutByte MY_MAC2 : DHCP_PutByte MY_MAC3 : DHCP_PutByte MY_MAC4 : DHCP_PutByte MY_MAC5 : DHCP_PutByte MY_MAC6
	clrf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte MY_MAC1 : DHCP_PutByte MY_MAC2 : DHCP_PutByte MY_MAC3 : DHCP_PutByte MY_MAC4 : DHCP_PutByte MY_MAC5 : DHCP_PutByte MY_MAC6
	movlw	30
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte MY_MAC1 : DHCP_PutByte MY_MAC2 : DHCP_PutByte MY_MAC3 : DHCP_PutByte MY_MAC4 : DHCP_PutByte MY_MAC5 : DHCP_PutByte MY_MAC6
	movlw	192
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte MY_MAC1 : DHCP_PutByte MY_MAC2 : DHCP_PutByte MY_MAC3 : DHCP_PutByte MY_MAC4 : DHCP_PutByte MY_MAC5 : DHCP_PutByte MY_MAC6
	clrf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte MY_MAC1 : DHCP_PutByte MY_MAC2 : DHCP_PutByte MY_MAC3 : DHCP_PutByte MY_MAC4 : DHCP_PutByte MY_MAC5 : DHCP_PutByte MY_MAC6
	clrf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte MY_MAC1 : DHCP_PutByte MY_MAC2 : DHCP_PutByte MY_MAC3 : DHCP_PutByte MY_MAC4 : DHCP_PutByte MY_MAC5 : DHCP_PutByte MY_MAC6
	movlw	8
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;If DhcpType = DHCP_REQUEST And DhcpUnicast = 0 Then
	movff	DHCPTYPE,SysBYTETempA
	movlw	3
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	DHCPUNICAST,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF259
;SELECTING: the offered address and the server that offered it
;DHCP_PutByte 50 : DHCP_PutByte 4
	movlw	50
	movwf	DHCPBYTE,ACCESS
	banksel	0
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 50 : DHCP_PutByte 4
	movlw	4
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_RxIP1 : DHCP_PutByte DHCP_RxIP2 : DHCP_PutByte DHCP_RxIP3 : DHCP_PutByte DHCP_RxIP4
	movff	DHCP_RXIP1,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_RxIP1 : DHCP_PutByte DHCP_RxIP2 : DHCP_PutByte DHCP_RxIP3 : DHCP_PutByte DHCP_RxIP4
	movff	DHCP_RXIP2,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_RxIP1 : DHCP_PutByte DHCP_RxIP2 : DHCP_PutByte DHCP_RxIP3 : DHCP_PutByte DHCP_RxIP4
	movff	DHCP_RXIP3,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_RxIP1 : DHCP_PutByte DHCP_RxIP2 : DHCP_PutByte DHCP_RxIP3 : DHCP_PutByte DHCP_RxIP4
	movff	DHCP_RXIP4,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 54 : DHCP_PutByte 4
	movlw	54
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 54 : DHCP_PutByte 4
	movlw	4
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_Server1 : DHCP_PutByte DHCP_Server2 : DHCP_PutByte DHCP_Server3 : DHCP_PutByte DHCP_Server4
	movff	DHCP_SERVER1,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_Server1 : DHCP_PutByte DHCP_Server2 : DHCP_PutByte DHCP_Server3 : DHCP_PutByte DHCP_Server4
	movff	DHCP_SERVER2,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_Server1 : DHCP_PutByte DHCP_Server2 : DHCP_PutByte DHCP_Server3 : DHCP_PutByte DHCP_Server4
	movff	DHCP_SERVER3,DHCPBYTE
	rcall	DHCP_PUTBYTE
;DHCP_PutByte DHCP_Server1 : DHCP_PutByte DHCP_Server2 : DHCP_PutByte DHCP_Server3 : DHCP_PutByte DHCP_Server4
	movff	DHCP_SERVER4,DHCPBYTE
	rcall	DHCP_PUTBYTE
;End If
ENDIF259
;DHCP_PutHostName DHCP_HOSTNAME
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable76
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable76
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable76
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSDHCPNAMEHANDLER
	movwf	SysDHCPNAMEHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysDHCPNAMEHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	rcall	DHCP_PUTHOSTNAME
;Parameters wanted: subnet mask, router, DNS server, lease time, server identifier
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	55
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	5
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	1
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	3
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	6
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	51
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 55 : DHCP_PutByte 5 : DHCP_PutByte 1 : DHCP_PutByte 3 : DHCP_PutByte 6 : DHCP_PutByte 51 : DHCP_PutByte 54
	movlw	54
	movwf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;DHCP_PutByte 255
	setf	DHCPBYTE,ACCESS
	rcall	DHCP_PUTBYTE
;If DhcpUnicast = 1 Then
	decf	DHCPUNICAST,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ELSE260_1
;IP_BuildHeaderTo DhcpSlot, DHCP_Server1, DHCP_Server2, DHCP_Server3, DHCP_Server4, IP_PROTO_UDP, UDP_HEADER_LENGTH + DHCP_MESSAGE_LENGTH
	movff	DHCPSLOT,IPTOSLOT
	movff	DHCP_SERVER1,IPTO1
	movff	DHCP_SERVER2,IPTO2
	movff	DHCP_SERVER3,IPTO3
	movff	DHCP_SERVER4,IPTO4
	movlw	17
	banksel	IPTOPROTO
	movwf	IPTOPROTO,BANKED
	movlw	52
	movwf	IPTOLENGTH,BANKED
	movlw	1
	movwf	IPTOLENGTH_H,BANKED
	banksel	0
	call	IP_BUILDHEADERTO
;Else
	bra	ENDIF260
ELSE260_1
;IP_BuildHeaderBroadcast IP_PROTO_UDP, UDP_HEADER_LENGTH + DHCP_MESSAGE_LENGTH
	movlw	17
	banksel	IPBCPROTO
	movwf	IPBCPROTO,BANKED
	movlw	52
	movwf	IPBCLENGTH,BANKED
	movlw	1
	movwf	IPBCLENGTH_H,BANKED
	banksel	0
	call	IP_BUILDHEADERBROADCAST
;End If
ENDIF260
;UDP_SegLength = UDP_HEADER_LENGTH + DHCP_MESSAGE_LENGTH
	movlw	52
	banksel	UDP_SEGLENGTH
	movwf	UDP_SEGLENGTH,BANKED
	movlw	1
	movwf	UDP_SEGLENGTH_H,BANKED
;EthFrame(UDP_SRCPORT) = 0
	banksel	SYSETHFRAME_34
	clrf	SYSETHFRAME_34,BANKED
;EthFrame(UDP_SRCPORT + 1) = DHCP_CLIENT_PORT
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	68
	movwf	INDF0,ACCESS
;EthFrame(UDP_DSTPORT) = 0
	banksel	SYSETHFRAME_36
	clrf	SYSETHFRAME_36,BANKED
;EthFrame(UDP_DSTPORT + 1) = DHCP_SERVER_PORT
	lfsr	0,ETHFRAME
	movlw	36
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	67
	movwf	INDF0,ACCESS
;EthFrame(UDP_LENGTH) = UDP_SegLength_H
	movffl	UDP_SEGLENGTH_H,SYSETHFRAME_38
;EthFrame(UDP_LENGTH + 1) = [byte]UDP_SegLength
	lfsr	0,ETHFRAME
	movlw	38
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	UDP_SEGLENGTH,INDF0
;UDP_SetChecksum
	banksel	0
	call	UDP_SETCHECKSUM
;If ENC_Transmit(IP_Length + IP_VERHL) Then
	movlw	14
	banksel	IP_LENGTH
	addwf	IP_LENGTH,W,BANKED
	banksel	WIZUTLENGTH
	movwf	WIZUTLENGTH,BANKED
	movlw	0
	banksel	IP_LENGTH_H
	addwfc	IP_LENGTH_H,W,BANKED
	banksel	WIZUTLENGTH_H
	movwf	WIZUTLENGTH_H,BANKED
	banksel	0
	call	FN_ENC_TRANSMIT
	banksel	ENC_TRANSMIT
	movf	ENC_TRANSMIT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF261
;Stat_DhcpSent++
	banksel	STAT_DHCPSENT
	incf	STAT_DHCPSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPSENT_H,F,BANKED
;Stat_UdpSent++
	incf	STAT_UDPSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_UDPSENT_H,F,BANKED
;End If
ENDIF261
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (135)
FN_DHCP_START
;Get an address: DISCOVER / OFFER, then REQUEST / ACK. Returns 1 when bound
;Dim DhcpTry As Byte
;DHCP_Start = 0
	banksel	DHCP_START
	clrf	DHCP_START,BANKED
;DHCP_Bound = 0
	clrf	DHCP_BOUND,ACCESS
;NET_SetIP 0, 0, 0, 0
	banksel	SETIP1
	clrf	SETIP1,BANKED
	clrf	SETIP2,BANKED
	clrf	SETIP3,BANKED
	clrf	SETIP4,BANKED
	banksel	0
	call	NET_SETIP
;IP_SetMaskGateway 0, 0, 0, 0, 0, 0, 0, 0
	banksel	SETMASK1
	clrf	SETMASK1,BANKED
	clrf	SETMASK2,BANKED
	clrf	SETMASK3,BANKED
	clrf	SETMASK4,BANKED
	clrf	SETGW1,BANKED
	clrf	SETGW2,BANKED
	clrf	SETGW3,BANKED
	clrf	SETGW4,BANKED
	banksel	0
	call	IP_SETMASKGATEWAY
;A new transaction ID: "GC" and the time since start-up
;DHCP_Xid = 0x47430000 + (Millis() And 0xFFFF)
	call	FN_MILLIS
	movff	MILLIS,SysTemp1
	movff	MILLIS_H,SysTemp1_H
	banksel	SYSTEMP1_U
	clrf	SysTemp1_U,BANKED
	clrf	SysTemp1_E,BANKED
	movlw	0
	addwf	SysTemp1,W,BANKED
	banksel	DHCP_XID
	movwf	DHCP_XID,BANKED
	movlw	0
	banksel	SYSTEMP1_H
	addwfc	SysTemp1_H,W,BANKED
	banksel	DHCP_XID_H
	movwf	DHCP_XID_H,BANKED
	movlw	67
	banksel	SYSTEMP1_U
	addwfc	SysTemp1_U,W,BANKED
	banksel	DHCP_XID_U
	movwf	DHCP_XID_U,BANKED
	movlw	71
	banksel	SYSTEMP1_E
	addwfc	SysTemp1_E,W,BANKED
	banksel	DHCP_XID_E
	movwf	DHCP_XID_E,BANKED
;DISCOVER until an OFFER arrives
;For DhcpTry = 1 To DHCP_RETRIES
;Legacy method
	clrf	DHCPTRY,ACCESS
SysForLoop22
	incf	DHCPTRY,F,ACCESS
;DHCP_SendMessage DHCP_DISCOVER, 0
	movlw	1
	movwf	DHCPTYPE,ACCESS
	clrf	DHCPUNICAST,ACCESS
	banksel	0
	rcall	DHCP_SENDMESSAGE
;If DHCP_WaitFor(DHCP_OFFER) Then Exit For
	movlw	2
	movwf	DHCPWANTED,ACCESS
	rcall	FN_DHCP_WAITFOR
	banksel	DHCP_WAITFOR
	movf	DHCP_WAITFOR,F,BANKED
	btfss	STATUS,Z,ACCESS
;If DHCP_WaitFor(DHCP_OFFER) Then Exit For
	bra	SysForLoopEnd22
;If DHCP_WaitFor(DHCP_OFFER) Then Exit For
;Next
	movlw	3
	subwf	DHCPTRY,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	SysForLoop22
SysForLoopEnd22
;If DHCP_RxType <> DHCP_OFFER Or DHCP_Answered = 0 Then Exit Function
	movff	DHCP_RXTYPE,SysBYTETempA
	movlw	2
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	DHCP_ANSWERED,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF239
;If DHCP_RxType <> DHCP_OFFER Or DHCP_Answered = 0 Then Exit Function
	banksel	0
	return
;If DHCP_RxType <> DHCP_OFFER Or DHCP_Answered = 0 Then Exit Function
ENDIF239
;Stat_DhcpOffers++
	banksel	STAT_DHCPOFFERS
	incf	STAT_DHCPOFFERS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	banksel	STAT_DHCPOFFERS_H
	incf	STAT_DHCPOFFERS_H,F,BANKED
;The offer: the address and the server that made it
;DHCP_Server1 = DHCP_RxServer1 : DHCP_Server2 = DHCP_RxServer2 : DHCP_Server3 = DHCP_RxServer3 : DHCP_Server4 = DHCP_RxServer4
	movff	DHCP_RXSERVER1,DHCP_SERVER1
;DHCP_Server1 = DHCP_RxServer1 : DHCP_Server2 = DHCP_RxServer2 : DHCP_Server3 = DHCP_RxServer3 : DHCP_Server4 = DHCP_RxServer4
	movff	DHCP_RXSERVER2,DHCP_SERVER2
;DHCP_Server1 = DHCP_RxServer1 : DHCP_Server2 = DHCP_RxServer2 : DHCP_Server3 = DHCP_RxServer3 : DHCP_Server4 = DHCP_RxServer4
	movff	DHCP_RXSERVER3,DHCP_SERVER3
;DHCP_Server1 = DHCP_RxServer1 : DHCP_Server2 = DHCP_RxServer2 : DHCP_Server3 = DHCP_RxServer3 : DHCP_Server4 = DHCP_RxServer4
	movff	DHCP_RXSERVER4,DHCP_SERVER4
;REQUEST the offered address until ACK or NAK
;For DhcpTry = 1 To DHCP_RETRIES
;Legacy method
	clrf	DHCPTRY,ACCESS
SysForLoop23
	incf	DHCPTRY,F,ACCESS
;DHCP_SendMessage DHCP_REQUEST, 0
	movlw	3
	movwf	DHCPTYPE,ACCESS
	clrf	DHCPUNICAST,ACCESS
	banksel	0
	rcall	DHCP_SENDMESSAGE
;If DHCP_WaitFor(DHCP_ACK) Then Exit For
	movlw	5
	movwf	DHCPWANTED,ACCESS
	rcall	FN_DHCP_WAITFOR
	banksel	DHCP_WAITFOR
	movf	DHCP_WAITFOR,F,BANKED
	btfss	STATUS,Z,ACCESS
;If DHCP_WaitFor(DHCP_ACK) Then Exit For
	bra	SysForLoopEnd23
;If DHCP_WaitFor(DHCP_ACK) Then Exit For
;If DHCP_RxType = DHCP_NAK And DHCP_Answered = 1 Then Exit Function
	movff	DHCP_RXTYPE,SysBYTETempA
	movlw	6
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	DHCP_ANSWERED,SysBYTETempA
	movlw	1
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF241
;If DHCP_RxType = DHCP_NAK And DHCP_Answered = 1 Then Exit Function
	banksel	0
	return
;If DHCP_RxType = DHCP_NAK And DHCP_Answered = 1 Then Exit Function
ENDIF241
;Next
	movlw	3
	subwf	DHCPTRY,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	SysForLoop23
SysForLoopEnd23
;If DHCP_RxType <> DHCP_ACK Or DHCP_Answered = 0 Then Exit Function
	movff	DHCP_RXTYPE,SysBYTETempA
	movlw	5
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	DHCP_ANSWERED,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF243
;If DHCP_RxType <> DHCP_ACK Or DHCP_Answered = 0 Then Exit Function
	banksel	0
	return
;If DHCP_RxType <> DHCP_ACK Or DHCP_Answered = 0 Then Exit Function
ENDIF243
;DHCP_Bind
	banksel	0
	call	DHCP_BIND
;DHCP_Start = 1
	movlw	1
	banksel	DHCP_START
	movwf	DHCP_START,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (202)
FN_DHCP_TICK
;Once a second: renew at half the lease, retry every 60 s, give the address up when the lease runs out
;DHCP_Tick = DHCP_TICK_NOTHING
	banksel	DHCP_TICK
	clrf	DHCP_TICK,BANKED
;If DHCP_Bound = 0 Then Exit Function
	movf	DHCP_BOUND,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF247
;If DHCP_Bound = 0 Then Exit Function
	banksel	0
	return
;If DHCP_Bound = 0 Then Exit Function
ENDIF247
;DHCP_Elapsed++
	incf	DHCP_ELAPSED,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_ELAPSED_H,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_ELAPSED_U,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	incf	DHCP_ELAPSED_E,F,ACCESS
;If DHCP_Elapsed >= DHCP_LeaseTime Then
	movff	DHCP_ELAPSED,SysLONGTempA
	movff	DHCP_ELAPSED_H,SysLONGTempA_H
	movff	DHCP_ELAPSED_U,SysLONGTempA_U
	movff	DHCP_ELAPSED_E,SysLONGTempA_E
	movff	DHCP_LEASETIME,SysLONGTempB
	movff	DHCP_LEASETIME_H,SysLONGTempB_H
	movff	DHCP_LEASETIME_U,SysLONGTempB_U
	movff	DHCP_LEASETIME_E,SysLONGTempB_E
	banksel	0
	call	SYSCOMPLESSTHAN32
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF248
;DHCP_Bound = 0
	clrf	DHCP_BOUND,ACCESS
;NET_SetIP 0, 0, 0, 0
	banksel	SETIP1
	clrf	SETIP1,BANKED
	clrf	SETIP2,BANKED
	clrf	SETIP3,BANKED
	clrf	SETIP4,BANKED
	banksel	0
	call	NET_SETIP
;IP_SetMaskGateway 0, 0, 0, 0, 0, 0, 0, 0
	banksel	SETMASK1
	clrf	SETMASK1,BANKED
	clrf	SETMASK2,BANKED
	clrf	SETMASK3,BANKED
	clrf	SETMASK4,BANKED
	clrf	SETGW1,BANKED
	clrf	SETGW2,BANKED
	clrf	SETGW3,BANKED
	clrf	SETGW4,BANKED
	banksel	0
	call	IP_SETMASKGATEWAY
;DHCP_Tick = DHCP_TICK_EXPIRED
	movlw	3
	banksel	DHCP_TICK
	movwf	DHCP_TICK,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF248
;If DHCP_Elapsed >= DHCP_LeaseTime / 2 Then
	movff	DHCP_LEASETIME,SysLONGTempA
	movff	DHCP_LEASETIME_H,SysLONGTempA_H
	movff	DHCP_LEASETIME_U,SysLONGTempA_U
	movff	DHCP_LEASETIME_E,SysLONGTempA_E
	movlw	2
	movwf	SysLONGTempB,ACCESS
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSDIVSUB32
	movff	SysLONGTempA,SysTemp1
	movff	SysLONGTempA_H,SysTemp1_H
	movff	SysLONGTempA_U,SysTemp1_U
	movff	SysLONGTempA_E,SysTemp1_E
	movff	DHCP_ELAPSED,SysLONGTempA
	movff	DHCP_ELAPSED_H,SysLONGTempA_H
	movff	DHCP_ELAPSED_U,SysLONGTempA_U
	movff	DHCP_ELAPSED_E,SysLONGTempA_E
	movff	SysTemp1,SysLONGTempB
	movff	SysTemp1_H,SysLONGTempB_H
	movff	SysTemp1_U,SysLONGTempB_U
	movff	SysTemp1_E,SysLONGTempB_E
	call	SYSCOMPLESSTHAN32
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF249
;If DHCP_RetryCountdown > 0 Then
	movf	DHCP_RETRYCOUNTDOWN,W,ACCESS
	sublw	0
	btfsc	STATUS, C,ACCESS
	bra	ENDIF250
;DHCP_RetryCountdown--
	decf	DHCP_RETRYCOUNTDOWN,F,ACCESS
;Exit Function
	return
;End If
ENDIF250
;If DHCP_Renew Then
	rcall	FN_DHCP_RENEW
	movf	DHCP_RENEW,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	bra	ELSE251_1
;DHCP_Tick = DHCP_TICK_RENEWED
	movlw	1
	banksel	DHCP_TICK
	movwf	DHCP_TICK,BANKED
;Else
	bra	ENDIF251
ELSE251_1
;DHCP_RetryCountdown = 60
	movlw	60
	movwf	DHCP_RETRYCOUNTDOWN,ACCESS
;DHCP_Tick = DHCP_TICK_FAILED
	movlw	2
	banksel	DHCP_TICK
	movwf	DHCP_TICK,BANKED
;End If
ENDIF251
;End If
ENDIF249
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DHCP.h (230)
FN_DHCP_WAITFOR
;Service the network until an answer of type DhcpWanted (or a NAK) arrives, or DHCP_TIMEOUT_MS. Returns 1 for DhcpWanted
;Dim DhcpWaitStart As Long
;DHCP_WaitFor = 0
	banksel	DHCP_WAITFOR
	clrf	DHCP_WAITFOR,BANKED
;DHCP_Answered = 0
	clrf	DHCP_ANSWERED,ACCESS
;DHCP_RxType = 0
	clrf	DHCP_RXTYPE,ACCESS
;DhcpWaitStart = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,DHCPWAITSTART
	movff	MILLIS_H,DHCPWAITSTART_H
	movff	MILLIS_U,DHCPWAITSTART_U
	movff	MILLIS_E,DHCPWAITSTART_E
;Do While Millis() - DhcpWaitStart < DHCP_TIMEOUT_MS
SysDoLoop_S11
	call	FN_MILLIS
	movf	dhcpwaitstart,W,ACCESS
	banksel	MILLIS
	subwf	millis,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movf	dhcpwaitstart_H,W,ACCESS
	banksel	MILLIS_H
	subwfb	millis_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movf	dhcpwaitstart_U,W,ACCESS
	banksel	MILLIS_U
	subwfb	millis_U,W,BANKED
	banksel	SYSTEMP1_U
	movwf	SysTemp1_U,BANKED
	movf	dhcpwaitstart_E,W,ACCESS
	banksel	MILLIS_E
	subwfb	millis_E,W,BANKED
	banksel	SYSTEMP1_E
	movwf	SysTemp1_E,BANKED
	movff	SysTemp1,SysLONGTempA
	movff	SysTemp1_H,SysLONGTempA_H
	movff	SysTemp1_U,SysLONGTempA_U
	movff	SysTemp1_E,SysLONGTempA_E
	movlw	184
	movwf	SysLONGTempB,ACCESS
	movlw	11
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN32
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E11
;ENC_Service
	call	ENC_SERVICE
;If DHCP_Answered = 1 Then
	decf	DHCP_ANSWERED,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF252
;If DHCP_RxType = DhcpWanted Then
	movf	DHCPWANTED,W,ACCESS
	subwf	DHCP_RXTYPE,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF253
;DHCP_WaitFor = 1
	movlw	1
	banksel	DHCP_WAITFOR
	movwf	DHCP_WAITFOR,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF253
;If DHCP_RxType = DHCP_NAK Then
	movlw	6
	subwf	DHCP_RXTYPE,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF254
;Stat_DhcpNaks++
	banksel	STAT_DHCPNAKS
	incf	STAT_DHCPNAKS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPNAKS_H,F,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF254
;Another type: keep waiting
;DHCP_Answered = 0
	clrf	DHCP_ANSWERED,ACCESS
;End If
ENDIF252
;Loop
	bra	SysDoLoop_S11
SysDoLoop_E11
;Stat_DhcpTimeouts++
	banksel	STAT_DHCPTIMEOUTS
	incf	STAT_DHCPTIMEOUTS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DHCPTIMEOUTS_H,F,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (349)
DNS_COUNTBAD
;Stat_DnsBad++
	banksel	STAT_DNSBAD
	incf	STAT_DNSBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DNSBAD_H,F,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (338)
DNS_FINISH
;The answer to our query: the result, and DNS_Resolve stops waiting
;DNS_Result = DnsFinal
	movff	DNSFINAL,DNS_RESULT
;DNS_Answered = 1
	movlw	1
	banksel	DNS_ANSWERED
	movwf	DNS_ANSWERED,BANKED
;If DnsFinal = DNS_RESULT_OK Then Stat_DnsAnswers++
	movf	DNSFINAL,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF340
;If DnsFinal = DNS_RESULT_OK Then Stat_DnsAnswers++
	banksel	STAT_DNSANSWERS
	incf	STAT_DNSANSWERS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DNSANSWERS_H,F,BANKED
;If DnsFinal = DNS_RESULT_OK Then Stat_DnsAnswers++
ENDIF340
;If DnsFinal = DNS_RESULT_NOT_FOUND Then Stat_DnsNotFound++
	movlw	4
	banksel	DNSFINAL
	subwf	DNSFINAL,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF341
;If DnsFinal = DNS_RESULT_NOT_FOUND Then Stat_DnsNotFound++
	banksel	STAT_DNSNOTFOUND
	incf	STAT_DNSNOTFOUND,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DNSNOTFOUND_H,F,BANKED
;If DnsFinal = DNS_RESULT_NOT_FOUND Then Stat_DnsNotFound++
ENDIF341
;If DnsFinal = DNS_RESULT_ERROR Then Stat_DnsErrors++
	movlw	5
	banksel	DNSFINAL
	subwf	DNSFINAL,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF342
;If DnsFinal = DNS_RESULT_ERROR Then Stat_DnsErrors++
	banksel	STAT_DNSERRORS
	incf	STAT_DNSERRORS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DNSERRORS_H,F,BANKED
;If DnsFinal = DNS_RESULT_ERROR Then Stat_DnsErrors++
ENDIF342
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (95)
DNS_INIT
;RAM is not cleared at reset
;DNS_SetServer 0, 0, 0, 0
	banksel	DNSSET1
	clrf	DNSSET1,BANKED
	clrf	DNSSET2,BANKED
	clrf	DNSSET3,BANKED
	clrf	DNSSET4,BANKED
	banksel	0
	call	DNS_SETSERVER
;DNS_Id = 0
	banksel	DNS_ID
	clrf	DNS_ID,BANKED
	clrf	DNS_ID_H,BANKED
;DNS_Answered = 0
	clrf	DNS_ANSWERED,BANKED
;DNS_Result = DNS_RESULT_NO_SERVER
	movlw	1
	movwf	DNS_RESULT,BANKED
;Stat_DnsQueries = 0
	banksel	STAT_DNSQUERIES
	clrf	STAT_DNSQUERIES,BANKED
	clrf	STAT_DNSQUERIES_H,BANKED
;Stat_DnsAnswers = 0
	clrf	STAT_DNSANSWERS,BANKED
	clrf	STAT_DNSANSWERS_H,BANKED
;Stat_DnsNotFound = 0
	clrf	STAT_DNSNOTFOUND,BANKED
	clrf	STAT_DNSNOTFOUND_H,BANKED
;Stat_DnsErrors = 0
	clrf	STAT_DNSERRORS,BANKED
	clrf	STAT_DNSERRORS_H,BANKED
;Stat_DnsBad = 0
	clrf	STAT_DNSBAD,BANKED
	clrf	STAT_DNSBAD_H,BANKED
;Stat_DnsTimeouts = 0
	clrf	STAT_DNSTIMEOUTS,BANKED
	clrf	STAT_DNSTIMEOUTS_H,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (357)
DNS_PRINTSTATS
;CONSOLE_Print "DNS queries " : CONSOLE_Number Stat_DnsQueries
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable152
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable152
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable152
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "DNS queries " : CONSOLE_Number Stat_DnsQueries
	movff	STAT_DNSQUERIES,CONVALUE
	movff	STAT_DNSQUERIES_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  answers " : CONSOLE_Number Stat_DnsAnswers
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable153
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable153
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable153
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  answers " : CONSOLE_Number Stat_DnsAnswers
	movff	STAT_DNSANSWERS,CONVALUE
	movff	STAT_DNSANSWERS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  not found " : CONSOLE_Number Stat_DnsNotFound
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable128
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable128
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable128
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  not found " : CONSOLE_Number Stat_DnsNotFound
	movff	STAT_DNSNOTFOUND,CONVALUE
	movff	STAT_DNSNOTFOUND_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  errors " : CONSOLE_Number Stat_DnsErrors
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable119
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable119
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable119
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  errors " : CONSOLE_Number Stat_DnsErrors
	movff	STAT_DNSERRORS,CONVALUE
	movff	STAT_DNSERRORS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  bad " : CONSOLE_Number Stat_DnsBad
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable143
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable143
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable143
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  bad " : CONSOLE_Number Stat_DnsBad
	movff	STAT_DNSBAD,CONVALUE
	movff	STAT_DNSBAD_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  timeouts " : CONSOLE_Number Stat_DnsTimeouts
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable144
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable144
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable144
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  timeouts " : CONSOLE_Number Stat_DnsTimeouts
	movff	STAT_DNSTIMEOUTS,CONVALUE
	movff	STAT_DNSTIMEOUTS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Source: ENC28J60_DNS.h (226)
DNS_PROCESSREPLY
;A datagram from port 53 to DNS_LOCAL_PORT is in EthFrame, UDP_SegLength bytes long
;Dim DnsCount, DnsRcode As Byte
;Dim DnsType, DnsClass, DnsRdLength As Word
;Only the answer to our latest query, from our server
;If DNS_Answered = 1 Then Exit Sub
	banksel	DNS_ANSWERED
	decf	DNS_ANSWERED,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF322
;If DNS_Answered = 1 Then Exit Sub
	banksel	0
	return
;If DNS_Answered = 1 Then Exit Sub
ENDIF322
;If UDP_SegLength < UDP_HEADER_LENGTH + DNS_HEADER_LENGTH Then
	movff	UDP_SEGLENGTH,SysWORDTempA
	movff	UDP_SEGLENGTH_H,SysWORDTempA_H
	movlw	20
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF323
;DNS_CountBad
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF323
;If EthFrame(IP_SRC) <> DNS_ServerIP1 Or EthFrame(IP_SRC + 1) <> DNS_ServerIP2 Or EthFrame(IP_SRC + 2) <> DNS_ServerIP3 Or EthFrame(IP_SRC + 3) <> DNS_ServerIP4 Then
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	movffl	SYSETHFRAME_26,SysBYTETempA
	movff	DNS_SERVERIP1,SysBYTETempB
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp1,SysBYTETempA
	movff	DNS_SERVERIP2,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp4
	movff	SysArrayTemp2,SysBYTETempA
	movff	DNS_SERVERIP3,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp1
	movff	SysArrayTemp3,SysBYTETempA
	movff	DNS_SERVERIP4,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysTemp4,W,BANKED
	movwf	SysTemp2,BANKED
	iorwf	SysTemp1,W,BANKED
	movwf	SysTemp3,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF324
;DNS_CountBad
	banksel	0
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF324
;If EthFrame(DNSO_ID) <> DNS_Id_H Or EthFrame(DNSO_ID + 1) <> [byte]DNS_Id Then
	lfsr	0,ETHFRAME
	movlw	42
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	movffl	SYSETHFRAME_42,SysBYTETempA
	movff	DNS_ID_H,SysBYTETempB
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp1,SysBYTETempA
	movff	DNS_ID,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF325
;DNS_CountBad
	banksel	0
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF325
;QR = 1: a response
;If (EthFrame(DNSO_FLAGS) And 0x80) = 0 Then
	movlw	128
	banksel	SYSETHFRAME_44
	andwf	SYSETHFRAME_44,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF326
;DNS_CountBad
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF326
;Response code: 3 = the name does not exist, others are server errors
;DnsRcode = EthFrame(DNSO_RCODE) And 0x0F
	movlw	15
	banksel	SYSETHFRAME_45
	andwf	SYSETHFRAME_45,W,BANKED
	banksel	DNSRCODE
	movwf	DNSRCODE,BANKED
;If DnsRcode = 3 Then
	movlw	3
	subwf	DNSRCODE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF327
;DNS_Finish DNS_RESULT_NOT_FOUND
	movlw	4
	movwf	DNSFINAL,BANKED
	banksel	0
	rcall	DNS_FINISH
;Exit Sub
	return
;End If
ENDIF327
;If DnsRcode <> 0 Then
	movf	DNSRCODE,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF328
;DNS_Finish DNS_RESULT_ERROR
	movlw	5
	movwf	DNSFINAL,BANKED
	banksel	0
	rcall	DNS_FINISH
;Exit Sub
	return
;End If
ENDIF328
;Never read past the datagram or the frame buffer
;DNS_End = UDP_SRCPORT + UDP_SegLength
	movlw	34
	banksel	UDP_SEGLENGTH
	addwf	UDP_SEGLENGTH,W,BANKED
	banksel	DNS_END
	movwf	DNS_END,BANKED
	movlw	0
	banksel	UDP_SEGLENGTH_H
	addwfc	UDP_SEGLENGTH_H,W,BANKED
	banksel	DNS_END_H
	movwf	DNS_END_H,BANKED
;If DNS_End > ETH_BUFFER_SIZE Then DNS_End = ETH_BUFFER_SIZE
	movff	DNS_END,SysWORDTempB
	movff	DNS_END_H,SysWORDTempB_H
	movlw	88
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF329
;If DNS_End > ETH_BUFFER_SIZE Then DNS_End = ETH_BUFFER_SIZE
	movlw	88
	banksel	DNS_END
	movwf	DNS_END,BANKED
	movlw	2
	movwf	DNS_END_H,BANKED
;If DNS_End > ETH_BUFFER_SIZE Then DNS_End = ETH_BUFFER_SIZE
ENDIF329
;DNS_Pos = DNSO_QUESTION
	movlw	54
	banksel	DNS_POS
	movwf	DNS_POS,BANKED
	clrf	DNS_POS_H,BANKED
;Questions: a name, type and class each. Counts over 255 are not expected
;If EthFrame(DNSO_QDCOUNT) <> 0 Or EthFrame(DNSO_ANCOUNT) <> 0 Then
	movffl	SYSETHFRAME_46,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movffl	SYSETHFRAME_48,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF330
;DNS_CountBad
	banksel	0
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF330
;DnsCount = EthFrame(DNSO_QDCOUNT + 1)
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSCOUNT
;Do While DnsCount > 0
SysDoLoop_S17
	banksel	DNSCOUNT
	movf	DNSCOUNT,W,BANKED
	sublw	0
	btfsc	STATUS, C,ACCESS
	bra	SysDoLoop_E17
;If DNS_SkipName = 0 Then
	banksel	0
	rcall	FN_DNS_SKIPNAME
	banksel	DNS_SKIPNAME
	movf	DNS_SKIPNAME,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF331
;DNS_CountBad
	banksel	0
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF331
;DNS_Pos = DNS_Pos + 4
	movlw	4
	addwf	DNS_POS,F,BANKED
	movlw	0
	addwfc	DNS_POS_H,F,BANKED
;DnsCount--
	decf	DNSCOUNT,F,BANKED
;Loop
	bra	SysDoLoop_S17
SysDoLoop_E17
;Answers: the first A record of class IN with 4 bytes of data; others (CNAME) are skipped
;DnsCount = EthFrame(DNSO_ANCOUNT + 1)
	lfsr	0,ETHFRAME
	movlw	48
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSCOUNT
;Do While DnsCount > 0
SysDoLoop_S18
	banksel	DNSCOUNT
	movf	DNSCOUNT,W,BANKED
	sublw	0
	btfsc	STATUS, C,ACCESS
	bra	SysDoLoop_E18
;If DNS_SkipName = 0 Then
	banksel	0
	rcall	FN_DNS_SKIPNAME
	banksel	DNS_SKIPNAME
	movf	DNS_SKIPNAME,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF332
;DNS_CountBad
	banksel	0
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF332
;Type, class, TTL, data length, then the data
;If DNS_Pos + 10 > DNS_End Then
	movlw	10
	addwf	DNS_POS,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	banksel	DNS_POS_H
	addwfc	DNS_POS_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SysWORDTempB
	movff	SysTemp1_H,SysWORDTempB_H
	movff	DNS_END,SysWORDTempA
	movff	DNS_END_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF333
;DNS_CountBad
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF333
;DnsType_H = EthFrame(DNS_Pos) : [byte]DnsType = EthFrame(DNS_Pos + 1)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DNSTYPE_H
;DnsType_H = EthFrame(DNS_Pos) : [byte]DnsType = EthFrame(DNS_Pos + 1)
	lfsr	0,ETHFRAME
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSTYPE
;DnsClass_H = EthFrame(DNS_Pos + 2) : [byte]DnsClass = EthFrame(DNS_Pos + 3)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSCLASS_H
;DnsClass_H = EthFrame(DNS_Pos + 2) : [byte]DnsClass = EthFrame(DNS_Pos + 3)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSCLASS
;DnsRdLength_H = EthFrame(DNS_Pos + 8) : [byte]DnsRdLength = EthFrame(DNS_Pos + 9)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	8
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSRDLENGTH_H
;DnsRdLength_H = EthFrame(DNS_Pos + 8) : [byte]DnsRdLength = EthFrame(DNS_Pos + 9)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	9
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSRDLENGTH
;DNS_Pos = DNS_Pos + 10
	movlw	10
	banksel	DNS_POS
	addwf	DNS_POS,F,BANKED
	movlw	0
	addwfc	DNS_POS_H,F,BANKED
;If DNS_Pos + DnsRdLength > DNS_End Then
	movf	DNSRDLENGTH,W,BANKED
	addwf	DNS_POS,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNSRDLENGTH_H
	movf	DNSRDLENGTH_H,W,BANKED
	addwfc	DNS_POS_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SysWORDTempB
	movff	SysTemp1_H,SysWORDTempB_H
	movff	DNS_END,SysWORDTempA
	movff	DNS_END_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF334
;DNS_CountBad
	rcall	DNS_COUNTBAD
;Exit Sub
	return
;End If
ENDIF334
;If DnsType = 1 And DnsClass = 1 And DnsRdLength = 4 Then
	movff	DNSTYPE,SysWORDTempA
	movff	DNSTYPE_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	movff	SysByteTempX,SysTemp3
	movff	DNSCLASS,SysWORDTempA
	movff	DNSCLASS_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	movff	SysByteTempX,SysTemp4
	movff	DNSRDLENGTH,SysWORDTempA
	movff	DNSRDLENGTH_H,SysWORDTempA_H
	movlw	4
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysTemp4,W,BANKED
	movwf	SysTemp1,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	ENDIF335
;DNS_RxIP1 = EthFrame(DNS_Pos) : DNS_RxIP2 = EthFrame(DNS_Pos + 1)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DNS_RXIP1
;DNS_RxIP1 = EthFrame(DNS_Pos) : DNS_RxIP2 = EthFrame(DNS_Pos + 1)
	lfsr	0,ETHFRAME
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNS_RXIP2
;DNS_RxIP3 = EthFrame(DNS_Pos + 2) : DNS_RxIP4 = EthFrame(DNS_Pos + 3)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNS_RXIP3
;DNS_RxIP3 = EthFrame(DNS_Pos + 2) : DNS_RxIP4 = EthFrame(DNS_Pos + 3)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNS_RXIP4
;DNS_Finish DNS_RESULT_OK
	banksel	DNSFINAL
	clrf	DNSFINAL,BANKED
	banksel	0
	rcall	DNS_FINISH
;Exit Sub
	return
;End If
ENDIF335
;DNS_Pos = DNS_Pos + DnsRdLength
	banksel	DNSRDLENGTH
	movf	DNSRDLENGTH,W,BANKED
	addwf	DNS_POS,F,BANKED
	movf	DNSRDLENGTH_H,W,BANKED
	addwfc	DNS_POS_H,F,BANKED
;DnsCount--
	decf	DNSCOUNT,F,BANKED
;Loop
	bra	SysDoLoop_S18
SysDoLoop_E18
;An answer without an IPv4 address
;DNS_Finish DNS_RESULT_NOT_FOUND
	movlw	4
	movwf	DNSFINAL,BANKED
	banksel	0
	bra	DNS_FINISH

;********************************************************************************

;Source: ENC28J60_DNS.h (115)
DNS_RESOLVE
;Look up the IPv4 address of DnsName into DnsIP1-4 (0.0.0.0 when it fails). DnsStatus is DNS_RESULT_OK, or why it
;failed. A Sub, not a Function: build 1664 copies a Function's Out parameters in, never back
;Dim DnsTry As Byte
;Dim DnsStart As Long
;DnsIP1 = 0 : DnsIP2 = 0 : DnsIP3 = 0 : DnsIP4 = 0
	banksel	DNSIP1
	clrf	DNSIP1,BANKED
;DnsIP1 = 0 : DnsIP2 = 0 : DnsIP3 = 0 : DnsIP4 = 0
	clrf	DNSIP2,BANKED
;DnsIP1 = 0 : DnsIP2 = 0 : DnsIP3 = 0 : DnsIP4 = 0
	clrf	DNSIP3,BANKED
;DnsIP1 = 0 : DnsIP2 = 0 : DnsIP3 = 0 : DnsIP4 = 0
	clrf	DNSIP4,BANKED
;DNS_Result = DNS_RESULT_NO_SERVER
	movlw	1
	movwf	DNS_RESULT,BANKED
;If DNS_ServerIP1 <> 0 Then
	movf	DNS_SERVERIP1,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF307
;For DnsTry = 1 To DNS_RETRIES
;Legacy method
	clrf	DNSTRY,BANKED
SysForLoop27
	incf	DNSTRY,F,BANKED
;DNS_SendQuery sets DNS_Result when it cannot send
;If DNS_SendQuery(DnsName) = 0 Then Exit For
	movff	SysDNSNAMEHandler,SysDNSQNAMEHandler
	movff	SysDNSNAMEHandler_H,SysDNSQNAMEHandler_H
	banksel	0
	rcall	FN_DNS_SENDQUERY
	banksel	DNS_SENDQUERY
	movf	DNS_SENDQUERY,F,BANKED
	btfsc	STATUS, Z,ACCESS
;If DNS_SendQuery(DnsName) = 0 Then Exit For
	bra	SysForLoopEnd27
;If DNS_SendQuery(DnsName) = 0 Then Exit For
;DnsStart = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,DNSSTART
	movff	MILLIS_H,DNSSTART_H
	movff	MILLIS_U,DNSSTART_U
	movff	MILLIS_E,DNSSTART_E
;Do While DNS_Answered = 0 And Millis() - DnsStart < DnsWaitMs
SysDoLoop_S16
	call	FN_MILLIS
	banksel	DNSSTART
	movf	dnsstart,W,BANKED
	subwf	millis,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNSSTART_H
	movf	dnsstart_H,W,BANKED
	subwfb	millis_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	banksel	DNSSTART_U
	movf	dnsstart_U,W,BANKED
	subwfb	millis_U,W,BANKED
	banksel	SYSTEMP1_U
	movwf	SysTemp1_U,BANKED
	banksel	DNSSTART_E
	movf	dnsstart_E,W,BANKED
	subwfb	millis_E,W,BANKED
	banksel	SYSTEMP1_E
	movwf	SysTemp1_E,BANKED
	movff	dns_answered,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	SysTemp1,SysLONGTempA
	movff	SysTemp1_H,SysLONGTempA_H
	movff	SysTemp1_U,SysLONGTempA_U
	movff	SysTemp1_E,SysLONGTempA_E
	movff	dnswaitms,SysLONGTempB
	movff	dnswaitms_H,SysLONGTempB_H
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSCOMPLESSTHAN32
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	SysDoLoop_E16
;ENC_Service
	banksel	0
	rcall	ENC_SERVICE
;Loop
	bra	SysDoLoop_S16
SysDoLoop_E16
;If DNS_Answered = 1 Then Exit For
	banksel	DNS_ANSWERED
	decf	DNS_ANSWERED,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If DNS_Answered = 1 Then Exit For
	bra	SysForLoopEnd27
;If DNS_Answered = 1 Then Exit For
;Stat_DnsTimeouts++
	banksel	STAT_DNSTIMEOUTS
	incf	STAT_DNSTIMEOUTS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DNSTIMEOUTS_H,F,BANKED
;DNS_Result = DNS_RESULT_TIMEOUT
	movlw	3
	banksel	DNS_RESULT
	movwf	DNS_RESULT,BANKED
;Next
	movlw	2
	subwf	DNSTRY,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop27
SysForLoopEnd27
;End If
ENDIF307
;If DNS_Result = DNS_RESULT_OK Then
	movf	DNS_RESULT,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF308
;DnsIP1 = DNS_RxIP1 : DnsIP2 = DNS_RxIP2 : DnsIP3 = DNS_RxIP3 : DnsIP4 = DNS_RxIP4
	movff	DNS_RXIP1,DNSIP1
;DnsIP1 = DNS_RxIP1 : DnsIP2 = DNS_RxIP2 : DnsIP3 = DNS_RxIP3 : DnsIP4 = DNS_RxIP4
	movff	DNS_RXIP2,DNSIP2
;DnsIP1 = DNS_RxIP1 : DnsIP2 = DNS_RxIP2 : DnsIP3 = DNS_RxIP3 : DnsIP4 = DNS_RxIP4
	movff	DNS_RXIP3,DNSIP3
;DnsIP1 = DNS_RxIP1 : DnsIP2 = DNS_RxIP2 : DnsIP3 = DNS_RxIP3 : DnsIP4 = DNS_RxIP4
	movff	DNS_RXIP4,DNSIP4
;End If
ENDIF308
;DnsStatus = DNS_Result
	movff	DNS_RESULT,DNSSTATUS
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (144)
FN_DNS_SENDQUERY
;Build and send an A query for DnsQName. Returns 1 when sent
;Dim DnsSlot, DnsChar, DnsLabel, DnsIndex As Byte
;Dim DnsLabelPos As Word
;DNS_SendQuery = 0
	banksel	DNS_SENDQUERY
	clrf	DNS_SENDQUERY,BANKED
;The next hop first: resolving uses EthFrame
;DnsSlot = IP_ResolveNextHop(DNS_ServerIP1, DNS_ServerIP2, DNS_ServerIP3, DNS_ServerIP4)
	movff	DNS_SERVERIP1,NEXTHOP1
	movff	DNS_SERVERIP2,NEXTHOP2
	movff	DNS_SERVERIP3,NEXTHOP3
	movff	DNS_SERVERIP4,NEXTHOP4
	banksel	0
	call	FN_IP_RESOLVENEXTHOP
	movff	IP_RESOLVENEXTHOP,DNSSLOT
;If DnsSlot = ARP_NOT_FOUND Then
	banksel	DNSSLOT
	incf	DNSSLOT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF312
;DNS_Result = DNS_RESULT_NO_SERVER
	movlw	1
	movwf	DNS_RESULT,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF312
;Header: a new ID, recursion desired, one question
;DNS_Id = DNS_Id + 1 + Millis()
	banksel	0
	call	FN_MILLIS
	movlw	1
	banksel	DNS_ID
	addwf	DNS_ID,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	banksel	DNS_ID_H
	addwfc	DNS_ID_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	banksel	MILLIS
	movf	MILLIS,W,BANKED
	banksel	SYSTEMP1
	addwf	SysTemp1,W,BANKED
	banksel	DNS_ID
	movwf	DNS_ID,BANKED
	movf	MILLIS_H,W,BANKED
	banksel	SYSTEMP1_H
	addwfc	SysTemp1_H,W,BANKED
	banksel	DNS_ID_H
	movwf	DNS_ID_H,BANKED
;For DnsIndex = 0 To DNS_HEADER_LENGTH - 1
;Legacy method
	setf	DNSINDEX,BANKED
SysForLoop28
	banksel	DNSINDEX
	incf	DNSINDEX,F,BANKED
;EthFrame(UDP_DATA + DnsIndex) = 0
	lfsr	0,ETHFRAME
	movlw	42
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	banksel	DNSINDEX
	movf	DNSINDEX,W,BANKED
	banksel	SYSTEMP1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;Next
	movff	DNSINDEX,SysBYTETempA
	movlw	11
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop28
SysForLoopEnd28
;EthFrame(DNSO_ID) = DNS_Id_H
	movffl	DNS_ID_H,SYSETHFRAME_42
;EthFrame(DNSO_ID + 1) = [byte]DNS_Id
	lfsr	0,ETHFRAME
	movlw	42
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	DNS_ID,INDF0
;EthFrame(DNSO_FLAGS) = 0x01
	movlw	1
	banksel	SYSETHFRAME_44
	movwf	SYSETHFRAME_44,BANKED
;EthFrame(DNSO_QDCOUNT + 1) = 1
	lfsr	0,ETHFRAME
	movlw	46
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	1
	movwf	INDF0,ACCESS
;Question name: "a.b.c" becomes 1 a 1 b 1 c 0
;DnsLabelPos = DNSO_QUESTION
	movlw	54
	banksel	DNSLABELPOS
	movwf	DNSLABELPOS,BANKED
	clrf	DNSLABELPOS_H,BANKED
;DNS_Pos = DNSO_QUESTION + 1
	movlw	55
	movwf	DNS_POS,BANKED
	clrf	DNS_POS_H,BANKED
;DnsLabel = 0
	clrf	DNSLABEL,BANKED
;For DnsIndex = 1 To Len(DnsQName)
	movff	SysDNSQNAMEHandler,SysLENTEMPHandler
	movff	SysDNSQNAMEHandler_H,SysLENTEMPHandler_H
	banksel	0
	call	FN_LEN
;Legacy method
	banksel	DNSINDEX
	clrf	DNSINDEX,BANKED
	movlw	1
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd29
SysForLoop29
	incf	DNSINDEX,F,BANKED
;DnsChar = DnsQName(DnsIndex)
	movf	DNSINDEX,W,BANKED
	banksel	SYSDNSQNAMEHANDLER
	addwf	SysDNSQNAMEHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysDNSQNAMEHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,DNSCHAR
;If DnsChar = 46 Then
	movlw	46
	banksel	DNSCHAR
	subwf	DNSCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE316_1
;"." ends a label
;If DnsLabel = 0 Then
	movf	DNSLABEL,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF320
;DNS_Result = DNS_RESULT_BAD_NAME
	movlw	2
	movwf	DNS_RESULT,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF320
;EthFrame(DnsLabelPos) = DnsLabel
	lfsr	0,ETHFRAME
	movf	DNSLABELPOS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNSLABELPOS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	DNSLABEL,INDF0
;DnsLabelPos = DNS_Pos
	movff	DNS_POS,DNSLABELPOS
	movff	DNS_POS_H,DNSLABELPOS_H
;DNS_Pos++
	incf	DNS_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	DNS_POS_H,F,BANKED
;DnsLabel = 0
	clrf	DNSLABEL,BANKED
;Else
	bra	ENDIF316
ELSE316_1
;If DnsLabel = 63 Then
	movlw	63
	subwf	DNSLABEL,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF321
;DNS_Result = DNS_RESULT_BAD_NAME
	movlw	2
	movwf	DNS_RESULT,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF321
;EthFrame(DNS_Pos) = DnsChar
	lfsr	0,ETHFRAME
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	DNSCHAR,INDF0
;DNS_Pos++
	incf	DNS_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	DNS_POS_H,F,BANKED
;DnsLabel++
	incf	DNSLABEL,F,BANKED
;End If
ENDIF316
;Next
	movf	LEN,W,BANKED
	subwf	DNSINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop29
SysForLoopEnd29
;If DnsLabel = 0 Then
	movf	DNSLABEL,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF318
;DNS_Result = DNS_RESULT_BAD_NAME
	movlw	2
	movwf	DNS_RESULT,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF318
;EthFrame(DnsLabelPos) = DnsLabel
	lfsr	0,ETHFRAME
	movf	DNSLABELPOS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNSLABELPOS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	DNSLABEL,INDF0
;End of the name, type A (1), class IN (1)
;EthFrame(DNS_Pos) = 0
	lfsr	0,ETHFRAME
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(DNS_Pos + 1) = 0
	lfsr	0,ETHFRAME
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(DNS_Pos + 2) = 1
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	1
	movwf	INDF0,ACCESS
;EthFrame(DNS_Pos + 3) = 0
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(DNS_Pos + 4) = 1
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	DNS_POS_H
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	4
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	1
	movwf	INDF0,ACCESS
;DNS_Pos = DNS_Pos + 5
	movlw	5
	banksel	DNS_POS
	addwf	DNS_POS,F,BANKED
	movlw	0
	addwfc	DNS_POS_H,F,BANKED
;UDP_SegLength = DNS_Pos - UDP_SRCPORT
	movlw	34
	subwf	DNS_POS,W,BANKED
	banksel	UDP_SEGLENGTH
	movwf	UDP_SEGLENGTH,BANKED
	movlw	0
	banksel	DNS_POS_H
	subwfb	DNS_POS_H,W,BANKED
	banksel	UDP_SEGLENGTH_H
	movwf	UDP_SEGLENGTH_H,BANKED
;IP_BuildHeaderTo DnsSlot, DNS_ServerIP1, DNS_ServerIP2, DNS_ServerIP3, DNS_ServerIP4, IP_PROTO_UDP, UDP_SegLength
	movff	DNSSLOT,IPTOSLOT
	movff	DNS_SERVERIP1,IPTO1
	movff	DNS_SERVERIP2,IPTO2
	movff	DNS_SERVERIP3,IPTO3
	movff	DNS_SERVERIP4,IPTO4
	movlw	17
	banksel	IPTOPROTO
	movwf	IPTOPROTO,BANKED
	movff	UDP_SEGLENGTH,IPTOLENGTH
	movff	UDP_SEGLENGTH_H,IPTOLENGTH_H
	banksel	0
	call	IP_BUILDHEADERTO
;EthFrame(UDP_SRCPORT) = DNS_LOCAL_PORT / 256
	movlw	195
	banksel	SYSETHFRAME_34
	movwf	SYSETHFRAME_34,BANKED
;EthFrame(UDP_SRCPORT + 1) = DNS_LOCAL_PORT And 255
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	133
	movwf	INDF0,ACCESS
;EthFrame(UDP_DSTPORT) = 0
	banksel	SYSETHFRAME_36
	clrf	SYSETHFRAME_36,BANKED
;EthFrame(UDP_DSTPORT + 1) = DNS_SERVER_PORT
	lfsr	0,ETHFRAME
	movlw	36
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	53
	movwf	INDF0,ACCESS
;EthFrame(UDP_LENGTH) = UDP_SegLength_H
	movffl	UDP_SEGLENGTH_H,SYSETHFRAME_38
;EthFrame(UDP_LENGTH + 1) = [byte]UDP_SegLength
	lfsr	0,ETHFRAME
	movlw	38
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	UDP_SEGLENGTH,INDF0
;UDP_SetChecksum
	banksel	0
	call	UDP_SETCHECKSUM
;DNS_Answered = 0
	banksel	DNS_ANSWERED
	clrf	DNS_ANSWERED,BANKED
;If ENC_Transmit(IP_Length + IP_VERHL) Then
	movlw	14
	addwf	IP_LENGTH,W,BANKED
	banksel	WIZUTLENGTH
	movwf	WIZUTLENGTH,BANKED
	movlw	0
	banksel	IP_LENGTH_H
	addwfc	IP_LENGTH_H,W,BANKED
	banksel	WIZUTLENGTH_H
	movwf	WIZUTLENGTH_H,BANKED
	banksel	0
	rcall	FN_ENC_TRANSMIT
	banksel	ENC_TRANSMIT
	movf	ENC_TRANSMIT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF319
;Stat_DnsQueries++
	banksel	STAT_DNSQUERIES
	incf	STAT_DNSQUERIES,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_DNSQUERIES_H,F,BANKED
;Stat_UdpSent++
	incf	STAT_UDPSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_UDPSENT_H,F,BANKED
;End If
ENDIF319
;DNS_SendQuery = 1
	movlw	1
	banksel	DNS_SENDQUERY
	movwf	DNS_SENDQUERY,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (111)
DNS_SETSERVER
;DNS_ServerIP1 = DnsSet1 : DNS_ServerIP2 = DnsSet2 : DNS_ServerIP3 = DnsSet3 : DNS_ServerIP4 = DnsSet4
	movff	DNSSET1,DNS_SERVERIP1
;DNS_ServerIP1 = DnsSet1 : DNS_ServerIP2 = DnsSet2 : DNS_ServerIP3 = DnsSet3 : DNS_ServerIP4 = DnsSet4
	movff	DNSSET2,DNS_SERVERIP2
;DNS_ServerIP1 = DnsSet1 : DNS_ServerIP2 = DnsSet2 : DNS_ServerIP3 = DnsSet3 : DNS_ServerIP4 = DnsSet4
	movff	DNSSET3,DNS_SERVERIP3
;DNS_ServerIP1 = DnsSet1 : DNS_ServerIP2 = DnsSet2 : DNS_ServerIP3 = DnsSet3 : DNS_ServerIP4 = DnsSet4
	movff	DNSSET4,DNS_SERVERIP4
	return

;********************************************************************************

;Source: ENC28J60_DNS.h (315)
FN_DNS_SKIPNAME
;Step DNS_Pos over a name: labels up to a 0, or up to a compression pointer. Returns 0 when it is malformed
;Dim DnsLen As Byte
;DNS_SkipName = 0
	banksel	DNS_SKIPNAME
	clrf	DNS_SKIPNAME,BANKED
;Do While DNS_Pos < DNS_End
SysDoLoop_S19
	movff	dns_pos,SysWORDTempA
	movff	dns_pos_H,SysWORDTempA_H
	movff	dns_end,SysWORDTempB
	movff	dns_end_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E19
;DnsLen = EthFrame(DNS_Pos)
	lfsr	0,ETHFRAME
	banksel	DNS_POS
	movf	DNS_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	DNS_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,DNSLEN
;If DnsLen = 0 Then
	movf	DNSLEN,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF336
;DNS_Pos++
	incf	DNS_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	DNS_POS_H,F,BANKED
;DNS_SkipName = 1
	movlw	1
	movwf	DNS_SKIPNAME,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF336
;If (DnsLen And 0xC0) = 0xC0 Then
	movlw	192
	andwf	DNSLEN,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	movlw	192
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF337
;Pointer: 2 bytes, the rest of the name is elsewhere
;DNS_Pos = DNS_Pos + 2
	movlw	2
	banksel	DNS_POS
	addwf	DNS_POS,F,BANKED
	movlw	0
	addwfc	DNS_POS_H,F,BANKED
;If DNS_Pos <= DNS_End Then DNS_SkipName = 1
	movff	DNS_POS,SysWORDTempB
	movff	DNS_POS_H,SysWORDTempB_H
	movff	DNS_END,SysWORDTempA
	movff	DNS_END_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF339
;If DNS_Pos <= DNS_End Then DNS_SkipName = 1
	movlw	1
	banksel	DNS_SKIPNAME
	movwf	DNS_SKIPNAME,BANKED
;If DNS_Pos <= DNS_End Then DNS_SkipName = 1
ENDIF339
;Exit Function
	banksel	0
	return
;End If
ENDIF337
;0x40 and 0x80 are not valid label types
;If DnsLen > 63 Then Exit Function
	banksel	DNSLEN
	movf	DNSLEN,W,BANKED
	sublw	63
	btfsc	STATUS, C,ACCESS
	bra	ENDIF338
;If DnsLen > 63 Then Exit Function
	banksel	0
	return
;If DnsLen > 63 Then Exit Function
ENDIF338
;DNS_Pos = DNS_Pos + DnsLen + 1
	movf	DNSLEN,W,BANKED
	addwf	DNS_POS,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	banksel	DNS_POS_H
	addwfc	DNS_POS_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	banksel	DNS_POS
	movwf	DNS_POS,BANKED
	movlw	0
	banksel	SYSTEMP1_H
	addwfc	SysTemp1_H,W,BANKED
	banksel	DNS_POS_H
	movwf	DNS_POS_H,BANKED
;Loop
	bra	SysDoLoop_S19
SysDoLoop_E19
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (289)
DOCOMMAND
;Dim IP1, IP2, IP3, IP4, ReadOk As Byte
;Select Case CommandChar
;Case "?"
SysSelect1Case1
	movlw	63
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case2
;PrintHelp
	call	PRINTHELP
;Case "d"
	bra	SysSelectEnd1
SysSelect1Case2
	movlw	100
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case3
;ShowENCStatus
	call	SHOWENCSTATUS
;Case "p"
	bra	SysSelectEnd1
SysSelect1Case3
	movlw	112
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case4
;Stack_PrintStats
	call	STACK_PRINTSTATS
;Case "h"
	bra	SysSelectEnd1
SysSelect1Case4
	movlw	104
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case5
;PrintNetConfig
	call	PRINTNETCONFIG
;Case "i"
	bra	SysSelectEnd1
SysSelect1Case5
	movlw	105
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case6
;ICMP_Ping ROUTER_IP1, ROUTER_IP2, ROUTER_IP3, ROUTER_IP4
	movlw	192
	banksel	PIP1
	movwf	PIP1,BANKED
	movlw	168
	movwf	PIP2,BANKED
	clrf	PIP3,BANKED
	movlw	250
	movwf	PIP4,BANKED
	banksel	0
	call	ICMP_PING
;Case "e"
	bra	SysSelectEnd1
SysSelect1Case6
	movlw	101
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case7
;CONSOLE_Print "IP: "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable30
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable30
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable30
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*4
	banksel	0
	call	CONSOLE_PRINT
;ReadIP IP1, IP2, IP3, IP4, ReadOk
	call	READIP
	movff	READIP1,IP1
	movff	READIP2,IP2
	movff	READIP3,IP3
	movff	READIP4,IP4
	movff	READIPOK,READOK
;If ReadOk = 1 Then
	banksel	READOK
	decf	READOK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE11_1
;ICMP_Ping IP1, IP2, IP3, IP4
	movff	IP1,PIP1
	movff	IP2,PIP2
	movff	IP3,PIP3
	movff	IP4,PIP4
	banksel	0
	call	ICMP_PING
;Else
	bra	ENDIF11
ELSE11_1
;CONSOLE_Print "not an IP address" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable31
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable31
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable31
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*17
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "not an IP address" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End If
ENDIF11
;Case "l"
	bra	SysSelectEnd1
SysSelect1Case7
	movlw	108
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case8
;SyslogCount++
	banksel	SYSLOGCOUNT
	incf	SYSLOGCOUNT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SYSLOGCOUNT_H,F,BANKED
;If Syslog_Begin Then
	banksel	0
	call	FN_SYSLOG_BEGIN
	banksel	SYSLOG_BEGIN
	movf	SYSLOG_BEGIN,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ELSE12_1
;Syslog_Text "Console msg "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable33
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable33
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable33
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*12
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Number SyslogCount
	movff	SYSLOGCOUNT,SYSLOGVALUE
	movff	SYSLOGCOUNT_H,SYSLOGVALUE_H
	call	SYSLOG_NUMBER
;Syslog_End
	call	SYSLOG_END
;CONSOLE_Print "Syslog sent" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable34
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable34
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable34
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Syslog sent" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Else
	bra	ENDIF12
ELSE12_1
;CONSOLE_Print "No syslog" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable35
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable35
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable35
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "No syslog" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End If
ENDIF12
;Case "t"
	bra	SysSelectEnd1
SysSelect1Case8
	movlw	116
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case9
;SNTP_PrintNow
	call	SNTP_PRINTNOW
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Case "y"
	bra	SysSelectEnd1
SysSelect1Case9
	movlw	121
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case10
;UpdateTime
	call	UPDATETIME
;Case "w"
	bra	SysSelectEnd1
SysSelect1Case10
	movlw	119
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case11
;If DHCP_Bound Then
	movf	DHCP_BOUND,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	bra	ELSE13_1
;If DHCP_Renew Then
	call	FN_DHCP_RENEW
	movf	DHCP_RENEW,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	bra	ELSE14_1
;CONSOLE_Print "DHCP renewed" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable22
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable22
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable22
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "DHCP renewed" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Else
	bra	ENDIF14
ELSE14_1
;CONSOLE_Print "DHCP renew failed" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable23
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable23
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable23
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*17
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "DHCP renew failed" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End If
ENDIF14
;Else
	bra	ENDIF13
ELSE13_1
;If Stack_StartAddress = 0 Then CONSOLE_Print "DHCP failed, fixed IP" : CONSOLE_CRLF
	call	FN_STACK_STARTADDRESS
	banksel	STACK_STARTADDRESS
	movf	STACK_STARTADDRESS,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF15
;If Stack_StartAddress = 0 Then CONSOLE_Print "DHCP failed, fixed IP" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable39
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable39
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable39
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*21
	banksel	0
	call	CONSOLE_PRINT
;If Stack_StartAddress = 0 Then CONSOLE_Print "DHCP failed, fixed IP" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;If Stack_StartAddress = 0 Then CONSOLE_Print "DHCP failed, fixed IP" : CONSOLE_CRLF
ENDIF15
;ARP_SendGratuitous
	banksel	0
	call	ARP_SENDGRATUITOUS
;End If
ENDIF13
;PrintNetConfig
	call	PRINTNETCONFIG
;Case "n"
	bra	SysSelectEnd1
SysSelect1Case11
	movlw	110
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case12
;LookUp DNS_NAME1
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable4
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable4
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable4
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSLOOKUPNAMEHANDLER
	movwf	SysLOOKUPNAMEHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysLOOKUPNAMEHandler_H,BANKED
;Using SYSSTRINGPARAM2*13
	banksel	0
	call	LOOKUP
;LookUp DNS_NAME2
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable5
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable5
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable5
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSLOOKUPNAMEHANDLER
	movwf	SysLOOKUPNAMEHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysLOOKUPNAMEHandler_H,BANKED
;Using SYSSTRINGPARAM2*14
	banksel	0
	call	LOOKUP
;LookUp DNS_NAME3
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable6
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable6
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable6
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSLOOKUPNAMEHANDLER
	movwf	SysLOOKUPNAMEHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysLOOKUPNAMEHandler_H,BANKED
;Using SYSSTRINGPARAM2*20
	banksel	0
	call	LOOKUP
;Case 10, 13
	bra	SysSelectEnd1
SysSelect1Case12
	movlw	10
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case12Val2
	bra	SysSelect1Case12Body
SysSelect1Case12Val2
	movlw	13
	subwf	COMMANDCHAR,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect1Case13
SysSelect1Case12Body
;ignore line ends
;Case Else
	bra	SysSelectEnd1
SysSelect1Case13
;CONSOLE_Print "? for help" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable46
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable46
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable46
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "? for help" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End Select
SysSelectEnd1
	return

;********************************************************************************

Delay_10US
D10US_START
	movlw	52
	movwf	DELAYTEMP,ACCESS
DelayUS0
	decfsz	DELAYTEMP,F,ACCESS
	bra	DelayUS0
	decfsz	SysWaitTemp10US, F,ACCESS
	bra	D10US_START
	return

;********************************************************************************

Delay_MS
	incf	SysWaitTempMS_H, F,ACCESS
DMS_START
	movlw	129
	movwf	DELAYTEMP2,ACCESS
DMS_OUTER
	movlw	40
	movwf	DELAYTEMP,ACCESS
DMS_INNER
	decfsz	DELAYTEMP, F,ACCESS
	bra	DMS_INNER
	decfsz	DELAYTEMP2, F,ACCESS
	bra	DMS_OUTER
	decfsz	SysWaitTempMS, F,ACCESS
	bra	DMS_START
	decfsz	SysWaitTempMS_H, F,ACCESS
	bra	DMS_START
	return

;********************************************************************************

Delay_S
DS_START
	movlw	232
	movwf	SysWaitTempMS,ACCESS
	movlw	3
	movwf	SysWaitTempMS_H,ACCESS
	rcall	Delay_MS
	decfsz	SysWaitTempS, F,ACCESS
	bra	DS_START
	return

;********************************************************************************

;Source: WIZ_Stack.h (628)
ENC_SERVICE
;Every socket is served whatever the link reads: the sockets are in the chip, and a socket left alone can hang
;WIZ_ServiceSocket WIZ_SOCK_WEB
	banksel	WIZSVSOCK
	clrf	WIZSVSOCK,BANKED
	banksel	0
	call	WIZ_SERVICESOCKET
;WIZ_ServiceSocket WIZ_SOCK_WEB2
	movlw	3
	banksel	WIZSVSOCK
	movwf	WIZSVSOCK,BANKED
	banksel	0
	call	WIZ_SERVICESOCKET
;WIZ_ServiceSocket WIZ_SOCK_CLIENT
	movlw	1
	banksel	WIZSVSOCK
	movwf	WIZSVSOCK,BANKED
	banksel	0
	call	WIZ_SERVICESOCKET
;If WIZ_UdpPort <> 0 Then WIZ_UdpService WIZ_SOCKET_UDP, WIZ_UdpPort
	movff	WIZ_UDPPORT,SysWORDTempA
	movff	WIZ_UDPPORT_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF70
;If WIZ_UdpPort <> 0 Then WIZ_UdpService WIZ_SOCKET_UDP, WIZ_UdpPort
	movlw	4
	banksel	WIZUSSOCK
	movwf	WIZUSSOCK,BANKED
	movff	WIZ_UDPPORT,WIZUSPORT
	movff	WIZ_UDPPORT_H,WIZUSPORT_H
	banksel	0
	call	WIZ_UDPSERVICE
;If WIZ_UdpPort <> 0 Then WIZ_UdpService WIZ_SOCKET_UDP, WIZ_UdpPort
ENDIF70
;WIZ_EchoService
	goto	WIZ_ECHOSERVICE

;********************************************************************************

;Source: WIZ_Stack.h (1011)
FN_ENC_TRANSMIT
;Send the UDP datagram the library built in EthFrame: ports from the UDP header fields, data from UDP_DATA,
;UDP_SegLength - 8 bytes, to the address IP_BuildHeader... recorded. Returns 1 when the chip reports it sent
;(0: not UDP, or no SEND_OK within 1 s, e.g. no ARP answer for a unicast)
;Dim WizUtSrc, WizUtDst, WizUtCount As Word
;Dim WizUtWait, WizUtIr, WizUtSock As Byte
;ENC_Transmit = 0
	banksel	ENC_TRANSMIT
	clrf	ENC_TRANSMIT,BANKED
;If EthFrame(IP_PROTO) <> IP_PROTO_UDP Then Exit Function
	movlw	17
	banksel	SYSETHFRAME_23
	subwf	SYSETHFRAME_23,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF455
;If EthFrame(IP_PROTO) <> IP_PROTO_UDP Then Exit Function
	banksel	0
	return
;If EthFrame(IP_PROTO) <> IP_PROTO_UDP Then Exit Function
ENDIF455
;WizUtSrc_H = EthFrame(UDP_SRCPORT) : [byte]WizUtSrc = EthFrame(UDP_SRCPORT + 1)
	movffl	SYSETHFRAME_34,WIZUTSRC_H
;WizUtSrc_H = EthFrame(UDP_SRCPORT) : [byte]WizUtSrc = EthFrame(UDP_SRCPORT + 1)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZUTSRC
;WizUtDst_H = EthFrame(UDP_DSTPORT) : [byte]WizUtDst = EthFrame(UDP_DSTPORT + 1)
	movffl	SYSETHFRAME_36,WIZUTDST_H
;WizUtDst_H = EthFrame(UDP_DSTPORT) : [byte]WizUtDst = EthFrame(UDP_DSTPORT + 1)
	lfsr	0,ETHFRAME
	movlw	36
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZUTDST
;WizUtCount = UDP_SegLength - UDP_HEADER_LENGTH
	movlw	8
	subwf	UDP_SEGLENGTH,W,BANKED
	banksel	WIZUTCOUNT
	movwf	WIZUTCOUNT,BANKED
	movlw	0
	banksel	UDP_SEGLENGTH_H
	subwfb	UDP_SEGLENGTH_H,W,BANKED
	banksel	WIZUTCOUNT_H
	movwf	WIZUTCOUNT_H,BANKED
;The socket: the serial bridge's own (always open on SERUDP_PORT), else the shared UDP socket on this local port
;(opened again when the port changes or it is not open). Two tests, not one with Or: a function call in an Or
;condition miscompiles (see CLAUDE.md pitfalls)
;WizUtSock = WIZ_SOCKET_UDP
	movlw	4
	movwf	WIZUTSOCK,BANKED
;If WizUtSock = WIZ_SOCKET_UDP Then
	movlw	4
	subwf	WIZUTSOCK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF456
;WizUtWait = 0
	clrf	WIZUTWAIT,BANKED
;If WizUtSrc <> WIZ_UdpPort Then WizUtWait = 1
	movff	WIZUTSRC,SysWORDTempA
	movff	WIZUTSRC_H,SysWORDTempA_H
	movff	WIZ_UDPPORT,SysWORDTempB
	movff	WIZ_UDPPORT_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF460
;If WizUtSrc <> WIZ_UdpPort Then WizUtWait = 1
	movlw	1
	banksel	WIZUTWAIT
	movwf	WIZUTWAIT,BANKED
;If WizUtSrc <> WIZ_UdpPort Then WizUtWait = 1
ENDIF460
;If WIZ_Status(WIZ_SOCKET_UDP) <> WIZ_SOCK_UDP Then WizUtWait = 1
	movlw	4
	banksel	WIZSTSOCK
	movwf	WIZSTSOCK,BANKED
	banksel	0
	call	FN_WIZ_STATUS
	movlw	34
	banksel	WIZ_STATUS
	subwf	WIZ_STATUS,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF461
;If WIZ_Status(WIZ_SOCKET_UDP) <> WIZ_SOCK_UDP Then WizUtWait = 1
	movlw	1
	movwf	WIZUTWAIT,BANKED
;If WIZ_Status(WIZ_SOCKET_UDP) <> WIZ_SOCK_UDP Then WizUtWait = 1
ENDIF461
;If WizUtWait = 1 Then
	decf	WIZUTWAIT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF462
;WIZ_Open WIZ_SOCKET_UDP, WIZ_MODE_UDP, WizUtSrc
	movlw	4
	banksel	WIZOPSOCK
	movwf	WIZOPSOCK,BANKED
	movlw	2
	movwf	WIZOPMODE,BANKED
	movff	WIZUTSRC,WIZOPPORT
	movff	WIZUTSRC_H,WIZOPPORT_H
	banksel	0
	call	WIZ_OPEN
;WIZ_UdpPort = WizUtSrc
	movff	WIZUTSRC,WIZ_UDPPORT
	movff	WIZUTSRC_H,WIZ_UDPPORT_H
;End If
ENDIF462
;End If
ENDIF456
;WIZ_Write WizUtSock, WIZ_BLK_REG, WIZ_SN_DIPR, WIZ_UdpDst1
	movff	WIZUTSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	12
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZ_UDPDST1,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WizUtSock, WIZ_BLK_REG, WIZ_SN_DIPR + 1, WIZ_UdpDst2
	movff	WIZUTSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	13
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZ_UDPDST2,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WizUtSock, WIZ_BLK_REG, WIZ_SN_DIPR + 2, WIZ_UdpDst3
	movff	WIZUTSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	14
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZ_UDPDST3,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WizUtSock, WIZ_BLK_REG, WIZ_SN_DIPR + 3, WIZ_UdpDst4
	movff	WIZUTSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	15
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZ_UDPDST4,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write16 WizUtSock, WIZ_BLK_REG, WIZ_SN_DPORT, WizUtDst
	movff	WIZUTSOCK,WIZW16SOCK
	movlw	1
	banksel	WIZW16BLK
	movwf	WIZW16BLK,BANKED
	movlw	16
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movff	WIZUTDST,WIZW16DATA
	movff	WIZUTDST_H,WIZW16DATA_H
	banksel	0
	call	WIZ_WRITE16
;WIZ_TxWrite WizUtSock, UDP_DATA, WizUtCount
	movff	WIZUTSOCK,WIZTXSOCK
	movlw	42
	banksel	WIZTXFROM
	movwf	WIZTXFROM,BANKED
	clrf	WIZTXFROM_H,BANKED
	movff	WIZUTCOUNT,WIZTXCOUNT
	movff	WIZUTCOUNT_H,WIZTXCOUNT_H
	banksel	0
	call	WIZ_TXWRITE
;WIZ_Command WizUtSock, WIZ_CMD_SEND
	movff	WIZUTSOCK,WIZCMDSOCK
	movlw	32
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;SEND_OK, or TIMEOUT (the chip could not resolve the address), at most 1 s
;For WizUtWait = 1 To 100
;Legacy method
	banksel	WIZUTWAIT
	clrf	WIZUTWAIT,BANKED
SysForLoop36
	incf	WIZUTWAIT,F,BANKED
;WizUtIr = WIZ_Read(WizUtSock, WIZ_BLK_REG, WIZ_SN_IR)
	movff	WIZUTSOCK,WIZRDSOCK
	movlw	1
	movwf	WIZRDBLK,BANKED
	movlw	2
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	call	FN_WIZ_READ
	movff	WIZ_READ,WIZUTIR
;If (WizUtIr And (WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT)) <> 0 Then Exit For
	movlw	24
	banksel	WIZUTIR
	andwf	WIZUTIR,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If (WizUtIr And (WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT)) <> 0 Then Exit For
	bra	SysForLoopEnd36
;If (WizUtIr And (WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT)) <> 0 Then Exit For
;Wait 10 ms
	movlw	10
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	rcall	Delay_MS
;Next
	movlw	100
	banksel	WIZUTWAIT
	subwf	WIZUTWAIT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop36
SysForLoopEnd36
;WIZ_Write WizUtSock, WIZ_BLK_REG, WIZ_SN_IR, WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT
	movff	WIZUTSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	24
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;(the libraries count Stat_UdpSent themselves)
;If (WizUtIr And WIZ_IR_SENDOK) <> 0 Then ENC_Transmit = 1
	movlw	16
	banksel	WIZUTIR
	andwf	WIZUTIR,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF459
;If (WizUtIr And WIZ_IR_SENDOK) <> 0 Then ENC_Transmit = 1
	movlw	1
	banksel	ENC_TRANSMIT
	movwf	ENC_TRANSMIT,BANKED
;If (WizUtIr And WIZ_IR_SENDOK) <> 0 Then ENC_Transmit = 1
ENDIF459
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:BYTE:, Source: stdbasic.h (427)
FN_FNLSL292
;Repeat NumBits
	movff	NUMBITS,SysRepeatTemp6
	banksel	SYSREPEATTEMP6
	movf	SYSREPEATTEMP6,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	SysRepeatLoopEnd6
SysRepeatLoop6
;Set C Off
	bcf	STATUS,C,ACCESS
;Rotate SysByteTempB Left
	rlcf	SYSBYTETEMPB,F,ACCESS
;End Repeat
	decfsz	SysRepeatTemp6,F,BANKED
	bra	SysRepeatLoop6
SysRepeatLoopEnd6
;FnLSL = SysByteTempB
	movff	SYSBYTETEMPB,FNLSL
	banksel	0
	return

;********************************************************************************

;Overloaded signature: LONG:BYTE:, Source: stdbasic.h (381)
FN_FNLSR287
;Repeat NumBits
	movff	NUMBITS,SysRepeatTemp5
	banksel	SYSREPEATTEMP5
	movf	SYSREPEATTEMP5,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	SysRepeatLoopEnd5
SysRepeatLoop5
;Set C Off
	bcf	STATUS,C,ACCESS
;Rotate SysLongTempB Right
	rrcf	SYSLONGTEMPB_E,F,ACCESS
	rrcf	SYSLONGTEMPB_U,F,ACCESS
	rrcf	SYSLONGTEMPB_H,F,ACCESS
	rrcf	SYSLONGTEMPB,F,ACCESS
;End Repeat
	decfsz	SysRepeatTemp5,F,BANKED
	bra	SysRepeatLoop5
SysRepeatLoopEnd5
;FnLSR = SysLongTempB
	movff	SYSLONGTEMPB,FNLSR
	movff	SYSLONGTEMPB_H,FNLSR_H
	movff	SYSLONGTEMPB_U,FNLSR_U
	movff	SYSLONGTEMPB_E,FNLSR_E
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (975)
FN_FRAMEISMYMAC
;FrameIsMyMAC = 0
	banksel	FRAMEISMYMAC
	clrf	FRAMEISMYMAC,BANKED
;If EthFrame(Offset) = MY_MAC1 And EthFrame(Offset + 1) = MY_MAC2 And EthFrame(Offset + 2) = MY_MAC3 Then
	lfsr	0,ETHFRAME
	banksel	OFFSET
	movf	OFFSET,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movf	OFFSET,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	banksel	OFFSET
	movf	OFFSET,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	movff	SysArrayTemp1,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp2,SysBYTETempA
	movlw	30
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp4
	movff	SysArrayTemp3,SysBYTETempA
	movlw	192
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysTemp4,W,BANKED
	movwf	SysTemp1,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	ENDIF453
;If EthFrame(Offset + 3) = MY_MAC4 And EthFrame(Offset + 4) = MY_MAC5 And EthFrame(Offset + 5) = MY_MAC6 Then FrameIsMyMAC = 1
	lfsr	0,ETHFRAME
	banksel	OFFSET
	movf	OFFSET,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	banksel	OFFSET
	movf	OFFSET,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	4
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	banksel	OFFSET
	movf	OFFSET,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	5
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	movff	SysArrayTemp1,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp4
	movff	SysArrayTemp3,SysBYTETempA
	movlw	8
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysTemp4,W,BANKED
	movwf	SysTemp1,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	ENDIF454
;If EthFrame(Offset + 3) = MY_MAC4 And EthFrame(Offset + 4) = MY_MAC5 And EthFrame(Offset + 5) = MY_MAC6 Then FrameIsMyMAC = 1
	movlw	1
	banksel	FRAMEISMYMAC
	movwf	FRAMEISMYMAC,BANKED
;If EthFrame(Offset + 3) = MY_MAC4 And EthFrame(Offset + 4) = MY_MAC5 And EthFrame(Offset + 5) = MY_MAC6 Then FrameIsMyMAC = 1
ENDIF454
;End If
ENDIF453
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (709)
FN_FWCHAR
;Character FwIndex (from 1) of FwText, a space past its end
;FwChar = 32
	movlw	32
	banksel	FWCHAR
	movwf	FWCHAR,BANKED
;If FwIndex <= Len(FwText) Then FwChar = FwText(FwIndex)
	movff	SysFWTEXTHandler,SysLENTEMPHandler
	movff	SysFWTEXTHandler_H,SysLENTEMPHandler_H
	banksel	0
	call	FN_LEN
	banksel	FWINDEX
	movf	FWINDEX,W,BANKED
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ENDIF419
;If FwIndex <= Len(FwText) Then FwChar = FwText(FwIndex)
	movf	FWINDEX,W,BANKED
	banksel	SYSFWTEXTHANDLER
	addwf	SysFWTEXTHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysFWTEXTHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,FWCHAR
;If FwIndex <= Len(FwText) Then FwChar = FwText(FwIndex)
ENDIF419
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (704)
FN_FWTWODIGITS
;The two-digit number at FwDigitPos in the build time
;FwTwoDigits = (FwTime(FwDigitPos) - 48) * 10 + FwTime(FwDigitPos + 1) - 48
	lfsr	0,FWTIME
	banksel	FWDIGITPOS
	movf	FWDIGITPOS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,FWTIME
	movf	FWDIGITPOS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	movlw	48
	subwf	SysArrayTemp1,W,BANKED
	movwf	SysTemp3,BANKED
	mullw	10
	movf	SysArrayTemp2,W,BANKED
	addwf	PRODL,W,ACCESS
	movwf	SysTemp3,BANKED
	movlw	48
	subwf	SysTemp3,W,BANKED
	banksel	FWTWODIGITS
	movwf	FWTWODIGITS,BANKED
	banksel	0
	return

;********************************************************************************

;Source: GCBVersionNumber.gcb (2)
FN_GCBBUILDSTR
;GCBBuildStr="452"
	lfsr	1,GCBBUILDSTR
	movlw	low StringTable85
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable85
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable85
	movwf	TBLPTRU,ACCESS
	goto	SYSREADSTRING

;********************************************************************************

;Source: GCBVersionNumber.gcb (5)
FN_GCBBUILDTIMESTR
;GCBBuildTimeStr="11-21-2026 09:56:57"
	lfsr	1,GCBBUILDTIMESTR
	movlw	low StringTable86
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable86
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable86
	movwf	TBLPTRU,ACCESS
	goto	SYSREADSTRING

;********************************************************************************

HADISCOVERY1
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	141
	movwf	SysWORDTempB,ACCESS
	movlw	7
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHADISCOVERY1
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHADISCOVERY1
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHADISCOVERY1
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHADISCOVERY1
	db	140,123,34,100,101,118,34,58,32,123,34,105,100,115,34,58,32,34,119,105,122,53
	db	50,48,48,45,56,34,44,32,34,110,97,109,101,34,58,32,34,87,73,90,53,50,48,48,45,56
	db	34,44,32,34,109,102,34,58,32,34,71,67,66,65,83,73,67,34,44,32,34,109,100,108,34,58
	db	32,34,80,73,67,49,56,70,52,55,81,52,51,32,43,32,87,73,90,110,101,116,32,87,53,50
	db	48,48,34,125,44,34,111,34,58,32,123,34,110,97,109,101,34,58,32,34,71,67,66,65
	db	83,73,67,32,69,78,67,50,56,74,54,48,32,115,116,97,99,107,34,125,44,34,115,116
	db	97,116,95,116,34,58,32,34,119,105,122,53,50,48,48,45,56,47,118,97,108,117,101,115
	db	34,44,34,97,118,116,121,95,116,34,58,32,34,119,105,122,53,50,48,48,45,56,47,115
	db	116,97,116,117,115,34,44,34,99,109,112,115,34,58,32,123,34,97,110,50,34,58,32,123
	db	34,112,34,58,32,34,115,101,110,115,111,114,34,44,32,34,110,97,109,101,34,58,32,34
	db	65,78,50,34,44,32,34,115,116,97,116,95,99,108,97,34,58,32,34,109,101,97,115,117
	db	114,101,109,101,110,116,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123
	db	123,32,118,97,108,117,101,95,106,115,111,110,46,97,32,125,125,34,44,32,34,117
	db	110,105,113,95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,97,110,50,34
	db	125,44,34,97,110,51,34,58,32,123,34,112,34,58,32,34,115,101,110,115,111,114,34,44
	db	32,34,110,97,109,101,34,58,32,34,65,78,51,34,44,32,34,115,116,97,116,95,99,108
	db	97,34,58,32,34,109,101,97,115,117,114,101,109,101,110,116,34,44,32,34,118,97
	db	108,95,116,112,108,34,58,32,34,123,123,32,118,97,108,117,101,95,106,115,111,110
	db	46,98,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34,119,105,122,53
	db	50,48,48,45,56,95,97,110,51,34,125,44,34,114,100,48,34,58,32,123,34,112,34,58
	db	32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101,34,58,32,34,82,68,48,34
	db	44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53,50,48,48,45,56,47,108,101
	db	100,47,48,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32,39,79,78
	db	39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46,100,124,105,110,116,124
	db	98,105,116,119,105,115,101,95,97,110,100,40,49,41,32,101,108,115,101,32,39,79
	db	70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34,119,105,122
	db	53,50,48,48,45,56,95,114,100,48,34,125,44,34,114,100,49,34,58,32,123,34,112,34
	db	58,32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101,34,58,32,34,82,68,49
	db	34,44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53,50,48,48,45,56,47,108
	db	101,100,47,49,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32,39,79
	db	78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46,100,124,105,110,116
	db	124,98,105,116,119,105,115,101,95,97,110,100,40,50,41,32,101,108,115,101,32,39
	db	79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34,119,105
	db	122,53,50,48,48,45,56,95,114,100,49,34,125,44,34,114,100,50,34,58,32,123,34,112
	db	34,58,32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101,34,58,32,34,82,68
	db	50,34,44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53,50,48,48,45,56,47
	db	108,101,100,47,50,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32,39
	db	79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46,100,124,105,110
	db	116,124,98,105,116,119,105,115,101,95,97,110,100,40,52,41,32,101,108,115,101,32
	db	39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34,119
	db	105,122,53,50,48,48,45,56,95,114,100,50,34,125,44,34,114,100,51,34,58,32,123,34
	db	112,34,58,32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101,34,58,32,34,82
	db	68,51,34,44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53,50,48,48,45,56
	db	47,108,101,100,47,51,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32
	db	39,79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46,100,124,105
	db	110,116,124,98,105,116,119,105,115,101,95,97,110,100,40,56,41,32,101,108,115,101
	db	32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34
	db	119,105,122,53,50,48,48,45,56,95,114,100,51,34,125,44,34,114,100,52,34,58,32,123
	db	34,112,34,58,32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101,34,58,32,34
	db	82,68,52,34,44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53,50,48,48,45
	db	56,47,108,101,100,47,52,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123
	db	32,39,79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46,100,124
	db	105,110,116,124,98,105,116,119,105,115,101,95,97,110,100,40,49,54,41,32,101,108
	db	115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58
	db	32,34,119,105,122,53,50,48,48,45,56,95,114,100,52,34,125,44,34,114,100,53,34,58
	db	32,123,34,112,34,58,32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101,34,58
	db	32,34,82,68,53,34,44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53,50,48
	db	48,45,56,47,108,101,100,47,53,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34
	db	123,123,32,39,79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46
	db	100,124,105,110,116,124,98,105,116,119,105,115,101,95,97,110,100,40,51,50,41,32
	db	101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100
	db	34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,100,53,34,125,44,34,114,100,54
	db	34,58,32,123,34,112,34,58,32,34,115,119,105,116,99,104,34,44,32,34,110,97,109,101
	db	34,58,32,34,82,68,54,34,44,32,34,99,109,100,95,116,34,58,32,34,119,105,122,53
	db	50,48,48,45,56,47,108,101,100,47,54,34,44,32,34,118,97,108,95,116,112,108,34,58
	db	32,34,123,123,32,39,79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111
	db	110,46,100,124,105,110,116,124,98,105,116,119,105,115,101,95,97,110,100,40,54,52
	db	41,32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95
	db	105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,100,54,34,125,44,34,114
	db	100,55,34,58,32,123,34,112,34,58,32,34,115,119,105,116,99,104,34,44,32,34,110,97
	db	109,101,34,58,32,34,82,68,55,34,44,32,34,99,109,100,95,116,34,58,32,34,119,105
	db	122,53,50,48,48,45,56,47,108,101,100,47,55,34,44,32,34,118,97,108,95,116,112,108
	db	34,58,32,34,123,123,32,39,79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111
	db	110,46,100,124,105,110,116,124,98,105,116,119,105,115,101,95,97,110,100,40,49,50
	db	56,41,32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113
	db	95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,100,55,34,125,44,34
	db	114,98,48,34,58,32,123,34,112,34,58,32,34,98,105,110,97,114,121,95,115,101,110,115
	db	111,114,34,44,32,34,110,97,109,101,34,58,32,34,82,66,48,34,44,32,34,118,97,108
	db	95,116,112,108,34,58,32,34,123,123,32,39,79,78,39,32,105,102,32,118,97,108,117,101
	db	95,106,115,111,110,46,112,124,105,110,116,124,98,105,116,119,105,115,101,95,97,110
	db	100,40,49,41,32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110
	db	105,113,95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,98,48,34,125
	db	44

;********************************************************************************

HADISCOVERY1_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHADISCOVERY1_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHADISCOVERY1_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHADISCOVERY1_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHADISCOVERY1_H
	db	7

;********************************************************************************

HADISCOVERY2
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	247
	movwf	SysWORDTempB,ACCESS
	movlw	3
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHADISCOVERY2
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHADISCOVERY2
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHADISCOVERY2
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHADISCOVERY2
	db	246,34,114,98,49,34,58,32,123,34,112,34,58,32,34,98,105,110,97,114,121,95,115,101
	db	110,115,111,114,34,44,32,34,110,97,109,101,34,58,32,34,82,66,49,34,44,32,34,118
	db	97,108,95,116,112,108,34,58,32,34,123,123,32,39,79,78,39,32,105,102,32,118,97,108
	db	117,101,95,106,115,111,110,46,112,124,105,110,116,124,98,105,116,119,105,115
	db	101,95,97,110,100,40,50,41,32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44
	db	32,34,117,110,105,113,95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114
	db	98,49,34,125,44,34,114,98,50,34,58,32,123,34,112,34,58,32,34,98,105,110,97,114
	db	121,95,115,101,110,115,111,114,34,44,32,34,110,97,109,101,34,58,32,34,82,66,50,34
	db	44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32,39,79,78,39,32,105,102
	db	32,118,97,108,117,101,95,106,115,111,110,46,112,124,105,110,116,124,98,105,116,119
	db	105,115,101,95,97,110,100,40,52,41,32,101,108,115,101,32,39,79,70,70,39,32,125,125
	db	34,44,32,34,117,110,105,113,95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56
	db	95,114,98,50,34,125,44,34,114,98,51,34,58,32,123,34,112,34,58,32,34,98,105,110
	db	97,114,121,95,115,101,110,115,111,114,34,44,32,34,110,97,109,101,34,58,32,34,82,66
	db	51,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32,39,79,78,39,32
	db	105,102,32,118,97,108,117,101,95,106,115,111,110,46,112,124,105,110,116,124,98,105
	db	116,119,105,115,101,95,97,110,100,40,56,41,32,101,108,115,101,32,39,79,70,70,39,32
	db	125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34,119,105,122,53,50,48,48
	db	45,56,95,114,98,51,34,125,44,34,114,98,52,34,58,32,123,34,112,34,58,32,34,98
	db	105,110,97,114,121,95,115,101,110,115,111,114,34,44,32,34,110,97,109,101,34,58
	db	32,34,82,66,52,34,44,32,34,118,97,108,95,116,112,108,34,58,32,34,123,123,32,39
	db	79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110,46,112,124,105,110
	db	116,124,98,105,116,119,105,115,101,95,97,110,100,40,49,54,41,32,101,108,115,101
	db	32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105,100,34,58,32,34
	db	119,105,122,53,50,48,48,45,56,95,114,98,52,34,125,44,34,114,98,53,34,58,32,123
	db	34,112,34,58,32,34,98,105,110,97,114,121,95,115,101,110,115,111,114,34,44,32,34,110
	db	97,109,101,34,58,32,34,82,66,53,34,44,32,34,118,97,108,95,116,112,108,34,58,32
	db	34,123,123,32,39,79,78,39,32,105,102,32,118,97,108,117,101,95,106,115,111,110
	db	46,112,124,105,110,116,124,98,105,116,119,105,115,101,95,97,110,100,40,51,50,41
	db	32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105,113,95,105
	db	100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,98,53,34,125,44,34,114,98
	db	54,34,58,32,123,34,112,34,58,32,34,98,105,110,97,114,121,95,115,101,110,115,111,114
	db	34,44,32,34,110,97,109,101,34,58,32,34,82,66,54,34,44,32,34,118,97,108,95,116
	db	112,108,34,58,32,34,123,123,32,39,79,78,39,32,105,102,32,118,97,108,117,101,95,106
	db	115,111,110,46,112,124,105,110,116,124,98,105,116,119,105,115,101,95,97,110,100,40
	db	54,52,41,32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32,34,117,110,105
	db	113,95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,98,54,34,125,44
	db	34,114,98,55,34,58,32,123,34,112,34,58,32,34,98,105,110,97,114,121,95,115,101,110
	db	115,111,114,34,44,32,34,110,97,109,101,34,58,32,34,82,66,55,34,44,32,34,118,97
	db	108,95,116,112,108,34,58,32,34,123,123,32,39,79,78,39,32,105,102,32,118,97,108,117
	db	101,95,106,115,111,110,46,112,124,105,110,116,124,98,105,116,119,105,115,101,95,97
	db	110,100,40,49,50,56,41,32,101,108,115,101,32,39,79,70,70,39,32,125,125,34,44,32
	db	34,117,110,105,113,95,105,100,34,58,32,34,119,105,122,53,50,48,48,45,56,95,114,98
	db	55,34,125,125,125

;********************************************************************************

HADISCOVERY2_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHADISCOVERY2_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHADISCOVERY2_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHADISCOVERY2_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHADISCOVERY2_H
	db	3

;********************************************************************************

;Source: hardwareconfig.h (115)
HARDWAREPRINTCONFIG
;Before WIZ_Init: the build's choice (the chip found is in ShowWIZStatus)
;CONSOLE_Print DHCP_HOSTNAME : CONSOLE_Print " PIC18F47Q43 " : CONSOLE_Number ChipMHz : CONSOLE_Print " MHz, "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable76
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable76
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable76
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print DHCP_HOSTNAME : CONSOLE_Print " PIC18F47Q43 " : CONSOLE_Number ChipMHz : CONSOLE_Print " MHz, "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable81
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable81
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable81
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*13
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print DHCP_HOSTNAME : CONSOLE_Print " PIC18F47Q43 " : CONSOLE_Number ChipMHz : CONSOLE_Print " MHz, "
	movlw	64
	movwf	CONVALUE,ACCESS
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print DHCP_HOSTNAME : CONSOLE_Print " PIC18F47Q43 " : CONSOLE_Number ChipMHz : CONSOLE_Print " MHz, "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable82
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable82
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable82
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "W" : CONSOLE_Number WIZ_CHIP
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable84
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable84
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable84
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "W" : CONSOLE_Number WIZ_CHIP
	movlw	80
	movwf	CONVALUE,ACCESS
	movlw	20
	movwf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Overloaded signature: STRING:byte:, Source: usart.h (3402)
HSERPRINT558
;PrintLen = PrintData(0)
	movff	SysPRINTDATAHandler,AFSR0
	movff	SysPRINTDATAHandler_H,AFSR0_H
	movff	INDF0,PRINTLEN
;If PrintLen <> 0 then
	banksel	PRINTLEN
	movf	PRINTLEN,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF376
;Write Data
;for SysPrintTemp = 1 to PrintLen
;Legacy method
	banksel	SYSPRINTTEMP
	clrf	SYSPRINTTEMP,BANKED
	movlw	1
	banksel	PRINTLEN
	subwf	PRINTLEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd32
SysForLoop32
	banksel	SYSPRINTTEMP
	incf	SYSPRINTTEMP,F,BANKED
;HSerSend(PrintData(SysPrintTemp),comport )
	movf	SYSPRINTTEMP,W,BANKED
	addwf	SysPRINTDATAHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysPRINTDATAHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,SERDATA
	banksel	0
	rcall	HSERSEND546
;next
	banksel	PRINTLEN
	movf	PRINTLEN,W,BANKED
	banksel	SYSPRINTTEMP
	subwf	SYSPRINTTEMP,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop32
SysForLoopEnd32
;End If
ENDIF376
;CR
;All Usarts
;--------------------------
;Specific USARTs
;------------------
	banksel	0
	return

;********************************************************************************

;Overloaded signature: LONG:byte:, Source: usart.h (3574)
HSERPRINT563
;Dim SysCalcTempA As Long
;Dim SysPrintBuffer(10)
;SysPrintBuffLen = 0
	banksel	SYSPRINTBUFFLEN
	clrf	SYSPRINTBUFFLEN,BANKED
;Do
SysDoLoop_S22
;Divide number by 10, remainder into buffer
;SysPrintBuffLen += 1
	banksel	SYSPRINTBUFFLEN
	incf	SYSPRINTBUFFLEN,F,BANKED
;SysPrintBuffer(SysPrintBuffLen) = SerPrintVal % 10
	lfsr	0,SYSPRINTBUFFER
	movf	SYSPRINTBUFFLEN,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SERPRINTVAL,SysLONGTempA
	movff	SERPRINTVAL_H,SysLONGTempA_H
	movff	SERPRINTVAL_U,SysLONGTempA_U
	movff	SERPRINTVAL_E,SysLONGTempA_E
	movlw	10
	movwf	SysLONGTempB,ACCESS
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movff	SysLONGTempX,INDF0
;SerPrintVal = SysCalcTempA
	movff	SYSCALCTEMPA,SERPRINTVAL
	movff	SYSCALCTEMPA_H,SERPRINTVAL_H
	movff	SYSCALCTEMPA_U,SERPRINTVAL_U
	movff	SYSCALCTEMPA_E,SERPRINTVAL_E
;Loop While SerPrintVal <> 0
	movff	serprintval,SysLONGTempA
	movff	serprintval_H,SysLONGTempA_H
	movff	serprintval_U,SysLONGTempA_U
	movff	serprintval_E,SysLONGTempA_E
	clrf	SysLONGTempB,ACCESS
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSCOMPEQUAL32
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
	bra	SysDoLoop_S22
SysDoLoop_E22
;Display
;For SysPrintTemp = SysPrintBuffLen To 1 Step -1
;Legacy method
	banksel	SYSPRINTBUFFLEN
	incf	SYSPRINTBUFFLEN,W,BANKED
	movwf	SYSPRINTTEMP,BANKED
	movlw	1
	subwf	SYSPRINTBUFFLEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd33
SysForLoop33
	decf	SYSPRINTTEMP,F,BANKED
;HSerSend(SysPrintBuffer(SysPrintTemp) + 48, comport  )
	lfsr	0,SYSPRINTBUFFER
	movf	SYSPRINTTEMP,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movlw	48
	addwf	INDF0,W,ACCESS
	banksel	SERDATA
	movwf	SERDATA,BANKED
	banksel	0
	rcall	HSERSEND546
;Next
	banksel	SYSPRINTTEMP
	movf	SYSPRINTTEMP,W,BANKED
	sublw	1
	btfss	STATUS, C,ACCESS
	bra	SysForLoop33
SysForLoopEnd33
;CR
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:, Source: usart.h (1952)
HSERSEND545
;Wait While TXIF = Off
SysWaitLoop2
	btfss	PIR4,U1TXIF,ACCESS
	bra	SysWaitLoop2
;TXREG = SerData
	movff	SERDATA,U1TXB
;Wait USART_DELAY
	movlw	1
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	goto	Delay_MS

;********************************************************************************

;Overloaded signature: BYTE:byte:, Source: usart.h (2071)
HSERSEND546
HSERSENDUSART1HANDLER
;USART_BLOCKING and NOT USART_TX_BLOCKING
;Wait While TXIF = Off
SysWaitLoop4
	btfss	PIR4,U1TXIF,ACCESS
	bra	SysWaitLoop4
;TXREG = SerData
	movff	SERDATA,U1TXB
;Wait USART_DELAY
	movlw	1
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	goto	Delay_MS

;********************************************************************************

;Overloaded signature: BYTE:, Source: WIZNET_18F47Q43_W5200-8.gcb (715)
HTTP_ACTION15
;Called by the web server for /t0 to /t9: toggle PORTD pin ActionNo (0 to 7), making it an output
;Dim ActionMask As Byte
;If ActionNo > 7 Then Exit Sub
	movf	ACTIONNO,W,ACCESS
	sublw	7
	btfss	STATUS, C,ACCESS
;If ActionNo > 7 Then Exit Sub
	return
;If ActionNo > 7 Then Exit Sub
;ActionMask = FnLSL(1, ActionNo)
	movlw	1
	movwf	SYSBYTETEMPB,ACCESS
	movff	ACTIONNO,NUMBITS
	call	FN_FNLSL292
	movff	SYSFNLSLBYTE,ACTIONMASK
;TRISD = TRISD And (ActionMask Xor 255)
	movlw	255
	xorwf	ACTIONMASK,W,ACCESS
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movf	TRISD,W,ACCESS
	andwf	SysTemp3,W,BANKED
	movwf	TRISD,ACCESS
;LATD = LATD Xor ActionMask
	movf	LATD,W,ACCESS
	xorwf	ACTIONMASK,W,ACCESS
	movwf	LATD,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_HTTP.h (248)
HTTP_EMIT
;Stream byte HTTP_StreamPos: written when it is in the wanted part (HTTP_From to HTTP_To - 1)
;If HTTP_StreamPos >= HTTP_From Then
	movff	HTTP_STREAMPOS,SysWORDTempA
	movff	HTTP_STREAMPOS_H,SysWORDTempA_H
	movff	HTTP_FROM,SysWORDTempB
	movff	HTTP_FROM_H,SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF196
;If HTTP_StreamPos < HTTP_To Then
	movff	HTTP_STREAMPOS,SysWORDTempA
	movff	HTTP_STREAMPOS_H,SysWORDTempA_H
	movff	HTTP_TO,SysWORDTempB
	movff	HTTP_TO_H,SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF197
;EthFrame(HTTP_Pos) = HttpEmitByte
	lfsr	0,ETHFRAME
	banksel	HTTP_POS
	movf	HTTP_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	HTTP_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	HTTPEMITBYTE,INDF0
;HTTP_Pos++
	incf	HTTP_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTP_POS_H,F,BANKED
;End If
ENDIF197
;End If
ENDIF196
;HTTP_StreamPos++
	banksel	HTTP_STREAMPOS
	incf	HTTP_STREAMPOS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTP_STREAMPOS_H,F,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_HTTP.h (182)
HTTP_FILLDATA
;Write HttpCount bytes of the reply, from byte HttpOffset, to EthFrame from TCP_DATA. The page is walked from its
;start, because each live value before the offset moves it by 2
;Dim HttpIndex, HttpLength As Word
;Dim HttpByte, HttpValueNo As Byte
;HTTP_Pos = TCP_DATA
	movlw	54
	banksel	HTTP_POS
	movwf	HTTP_POS,BANKED
	clrf	HTTP_POS_H,BANKED
;HTTP_From = HttpOffset
	movff	HTTPOFFSET,HTTP_FROM
	movff	HTTPOFFSET_H,HTTP_FROM_H
;HTTP_To = HttpOffset + HttpCount
	movf	HTTPCOUNT,W,BANKED
	addwf	HTTPOFFSET,W,BANKED
	movwf	HTTP_TO,BANKED
	movf	HTTPCOUNT_H,W,BANKED
	addwfc	HTTPOFFSET_H,W,BANKED
	movwf	HTTP_TO_H,BANKED
;HTTP_StreamPos = HttpOffset
	movff	HTTPOFFSET,HTTP_STREAMPOS
	movff	HTTPOFFSET_H,HTTP_STREAMPOS_H
;If HTTP_Reply = HTTP_REPLY_REDIRECT Then
	movlw	3
	subwf	HTTP_REPLY,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF179
;For HttpIndex = HttpOffset + 1 To HTTP_To
;Legacy method
	movlw	1
	addwf	HTTPOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	HTTPOFFSET_H
	addwfc	HTTPOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	subwf	SysTemp2,W,BANKED
	banksel	HTTPINDEX
	movwf	HTTPINDEX,BANKED
	movlw	0
	banksel	SYSTEMP2_H
	subwfb	SysTemp2_H,W,BANKED
	banksel	HTTPINDEX_H
	movwf	HTTPINDEX_H,BANKED
	movlw	1
	addwf	HTTPOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	HTTPOFFSET_H
	addwfc	HTTPOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempB
	movff	SysTemp2_H,SysWORDTempB_H
	movff	HTTP_TO,SysWORDTempA
	movff	HTTP_TO_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd14
SysForLoop14
	banksel	HTTPINDEX
	incf	HTTPINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTPINDEX_H,F,BANKED
;ReadTable HTTP_Header302, HttpIndex, HttpByte
	movff	HTTPINDEX,SYSSTRINGA
	banksel	0
	rcall	HTTP_HEADER302
	banksel	HTTPBYTE
	movwf	HTTPBYTE,BANKED
;HTTP_Emit HttpByte
	movff	HTTPBYTE,HTTPEMITBYTE
	banksel	0
	rcall	HTTP_EMIT
;Next
	movff	HTTPINDEX,SysWORDTempA
	movff	HTTPINDEX_H,SysWORDTempA_H
	movff	HTTP_TO,SysWORDTempB
	movff	HTTP_TO_H,SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop14
SysForLoopEnd14
;Exit Sub
	return
;End If
ENDIF179
;If HTTP_Reply <> HTTP_REPLY_PAGE Then
	decf	HTTP_REPLY,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF180
;For HttpIndex = HttpOffset + 1 To HTTP_To
;Legacy method
	movlw	1
	addwf	HTTPOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	HTTPOFFSET_H
	addwfc	HTTPOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	subwf	SysTemp2,W,BANKED
	banksel	HTTPINDEX
	movwf	HTTPINDEX,BANKED
	movlw	0
	banksel	SYSTEMP2_H
	subwfb	SysTemp2_H,W,BANKED
	banksel	HTTPINDEX_H
	movwf	HTTPINDEX_H,BANKED
	movlw	1
	addwf	HTTPOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	HTTPOFFSET_H
	addwfc	HTTPOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempB
	movff	SysTemp2_H,SysWORDTempB_H
	movff	HTTP_TO,SysWORDTempA
	movff	HTTP_TO_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd15
SysForLoop15
	banksel	HTTPINDEX
	incf	HTTPINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTPINDEX_H,F,BANKED
;ReadTable HTTP_Header404, HttpIndex, HttpByte
	movff	HTTPINDEX,SYSSTRINGA
	banksel	0
	rcall	HTTP_HEADER404
	banksel	HTTPBYTE
	movwf	HTTPBYTE,BANKED
;HTTP_Emit HttpByte
	movff	HTTPBYTE,HTTPEMITBYTE
	banksel	0
	rcall	HTTP_EMIT
;Next
	movff	HTTPINDEX,SysWORDTempA
	movff	HTTPINDEX_H,SysWORDTempA_H
	movff	HTTP_TO,SysWORDTempB
	movff	HTTP_TO_H,SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop15
SysForLoopEnd15
;Exit Sub
	return
;End If
ENDIF180
;Header: stream bytes 0 to HTTP_HeadLength - 1
;If HttpOffset < HTTP_HeadLength Then
	movff	HTTPOFFSET,SysWORDTempA
	movff	HTTPOFFSET_H,SysWORDTempA_H
	movff	HTTP_HEADLENGTH,SysWORDTempB
	movff	HTTP_HEADLENGTH_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF181
;For HttpIndex = HttpOffset + 1 To HTTP_HeadLength
;Legacy method
	movlw	1
	banksel	HTTPOFFSET
	addwf	HTTPOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	HTTPOFFSET_H
	addwfc	HTTPOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	subwf	SysTemp2,W,BANKED
	banksel	HTTPINDEX
	movwf	HTTPINDEX,BANKED
	movlw	0
	banksel	SYSTEMP2_H
	subwfb	SysTemp2_H,W,BANKED
	banksel	HTTPINDEX_H
	movwf	HTTPINDEX_H,BANKED
	movlw	1
	addwf	HTTPOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	HTTPOFFSET_H
	addwfc	HTTPOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempB
	movff	SysTemp2_H,SysWORDTempB_H
	movff	HTTP_HEADLENGTH,SysWORDTempA
	movff	HTTP_HEADLENGTH_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd16
SysForLoop16
	banksel	HTTPINDEX
	incf	HTTPINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTPINDEX_H,F,BANKED
;If HTTP_StreamPos >= HTTP_To Then Exit Sub
	movff	HTTP_STREAMPOS,SysWORDTempA
	movff	HTTP_STREAMPOS_H,SysWORDTempA_H
	movff	HTTP_TO,SysWORDTempB
	movff	HTTP_TO_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If HTTP_StreamPos >= HTTP_To Then Exit Sub
	return
;If HTTP_StreamPos >= HTTP_To Then Exit Sub
;If HTTP_Json = HTTP_TYPE_JSON Then
	banksel	HTTP_JSON
	decf	HTTP_JSON,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE192_1
;ReadTable HTTP_HeaderJson, HttpIndex, HttpByte
	movff	HTTPINDEX,SYSSTRINGA
	banksel	0
	rcall	HTTP_HEADERJSON
	banksel	HTTPBYTE
	movwf	HTTPBYTE,BANKED
;Else
	bra	ENDIF192
ELSE192_1
;ReadTable HTTP_Header200, HttpIndex, HttpByte
	movff	HTTPINDEX,SYSSTRINGA
	banksel	0
	rcall	HTTP_HEADER200
	banksel	HTTPBYTE
	movwf	HTTPBYTE,BANKED
;End If
ENDIF192
;HTTP_Emit HttpByte
	movff	HTTPBYTE,HTTPEMITBYTE
	banksel	0
	rcall	HTTP_EMIT
;Next
	movff	HTTPINDEX,SysWORDTempA
	movff	HTTPINDEX_H,SysWORDTempA_H
	movff	HTTP_HEADLENGTH,SysWORDTempB
	movff	HTTP_HEADLENGTH_H,SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop16
SysForLoopEnd16
;End If
ENDIF181
;Page, with each 0 byte expanded to the next live value
;HTTP_StreamPos = HTTP_HeadLength
	movff	HTTP_HEADLENGTH,HTTP_STREAMPOS
	movff	HTTP_HEADLENGTH_H,HTTP_STREAMPOS_H
;HttpValueNo = 0
	banksel	HTTPVALUENO
	clrf	HTTPVALUENO,BANKED
;HttpLength = HTTP_PageLength(HTTP_PageNo)
	movff	HTTP_PAGENO,PAGENO
	banksel	0
	rcall	FN_HTTP_PAGELENGTH6
	movff	SYSHTTP_PAGELENGTHWORD,HTTPLENGTH
	movff	SYSHTTP_PAGELENGTHWORD_H,HTTPLENGTH_H
;For HttpIndex = 1 To HttpLength
;Legacy method
	banksel	HTTPINDEX
	clrf	HTTPINDEX,BANKED
	clrf	HTTPINDEX_H,BANKED
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	movff	HTTPLENGTH,SysWORDTempA
	movff	HTTPLENGTH_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd17
SysForLoop17
	banksel	HTTPINDEX
	incf	HTTPINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTPINDEX_H,F,BANKED
;If HTTP_StreamPos >= HTTP_To Then Exit Sub
	movff	HTTP_STREAMPOS,SysWORDTempA
	movff	HTTP_STREAMPOS_H,SysWORDTempA_H
	movff	HTTP_TO,SysWORDTempB
	movff	HTTP_TO_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If HTTP_StreamPos >= HTTP_To Then Exit Sub
	return
;If HTTP_StreamPos >= HTTP_To Then Exit Sub
;HttpByte = HTTP_PageByte(HTTP_PageNo, HttpIndex)
	movff	HTTP_PAGENO,PAGENO
	movff	HTTPINDEX,PAGEINDEX
	movff	HTTPINDEX_H,PAGEINDEX_H
	rcall	FN_HTTP_PAGEBYTE7
	movff	SYSHTTP_PAGEBYTEBYTE,HTTPBYTE
;If HttpByte = 0 Then
	banksel	HTTPBYTE
	movf	HTTPBYTE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE184_1
;HttpValueNo++
	incf	HTTPVALUENO,F,BANKED
;HttpByte = HTTP_PageValue(HTTP_PageNo, HttpValueNo)
	movff	HTTP_PAGENO,PAGENO
	movff	HTTPVALUENO,VALUENO
	banksel	0
	rcall	FN_HTTP_PAGEVALUE11
	movff	SYSHTTP_PAGEVALUEBYTE,HTTPBYTE
;Three characters: hundreds, tens, units, with leading spaces
;If HttpByte >= 100 Then
	movlw	100
	banksel	HTTPBYTE
	subwf	HTTPBYTE,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ELSE194_1
;HTTP_Emit 48 + HttpByte / 100
	movff	HTTPBYTE,SysBYTETempA
	movlw	100
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSDIVSUB
	movlw	48
	addwf	SysBYTETempA,W,ACCESS
	banksel	HTTPEMITBYTE
	movwf	HTTPEMITBYTE,BANKED
	banksel	0
	rcall	HTTP_EMIT
;Else
	bra	ENDIF194
ELSE194_1
;HTTP_Emit 32
	movlw	32
	movwf	HTTPEMITBYTE,BANKED
	banksel	0
	rcall	HTTP_EMIT
;End If
ENDIF194
;If HttpByte >= 10 Then
	movlw	10
	banksel	HTTPBYTE
	subwf	HTTPBYTE,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ELSE195_1
;HTTP_Emit 48 + (HttpByte / 10) % 10
	movff	HTTPBYTE,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSDIVSUB
	movff	SysBYTETempA,SysTemp3
	movff	SysTemp3,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	call	SYSDIVSUB
	movlw	48
	addwf	SysBYTETempX,W,ACCESS
	banksel	HTTPEMITBYTE
	movwf	HTTPEMITBYTE,BANKED
	banksel	0
	rcall	HTTP_EMIT
;Else
	bra	ENDIF195
ELSE195_1
;HTTP_Emit 32
	movlw	32
	movwf	HTTPEMITBYTE,BANKED
	banksel	0
	rcall	HTTP_EMIT
;End If
ENDIF195
;HTTP_Emit 48 + HttpByte % 10
	movff	HTTPBYTE,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	call	SYSDIVSUB
	movlw	48
	addwf	SysBYTETempX,W,ACCESS
	banksel	HTTPEMITBYTE
	movwf	HTTPEMITBYTE,BANKED
	banksel	0
	rcall	HTTP_EMIT
;Else
	bra	ENDIF184
ELSE184_1
;HTTP_Emit HttpByte
	movff	HTTPBYTE,HTTPEMITBYTE
	banksel	0
	rcall	HTTP_EMIT
;End If
ENDIF184
;Next
	movff	HTTPINDEX,SysWORDTempA
	movff	HTTPINDEX_H,SysWORDTempA_H
	movff	HTTPLENGTH,SysWORDTempB
	movff	HTTPLENGTH_H,SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop17
SysForLoopEnd17
	return

;********************************************************************************

;Source: ENC28J60_HTTP.h (106)
HTTP_HANDLEDATA
;A request (or the start of one) is in EthFrame from TCP_RxData, TCP_RxLength bytes
;Dim HttpPathChar, HttpPathNext As Byte
;Dim HttpValues, HttpLenIndex, HttpLength As Word
;HTTP_Reply = HTTP_REPLY_NOT_FOUND
	movlw	2
	banksel	HTTP_REPLY
	movwf	HTTP_REPLY,BANKED
;"GET /": G E T space slash
;If TCP_RxLength >= 6 Then
	movff	TCP_RXLENGTH,SysWORDTempA
	movff	TCP_RXLENGTH_H,SysWORDTempA_H
	movlw	6
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF162
;If EthFrame(TCP_RxData) = 71 And EthFrame(TCP_RxData + 1) = 69 And EthFrame(TCP_RxData + 2) = 84 And EthFrame(TCP_RxData + 3) = 32 Then
	lfsr	0,ETHFRAME
	banksel	TCP_RXDATA
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	lfsr	0,ETHFRAME
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp4
	movff	SysArrayTemp1,SysBYTETempA
	movlw	71
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp2,SysBYTETempA
	movlw	69
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp1
	movff	SysArrayTemp3,SysBYTETempA
	movlw	84
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp2
	movff	SysArrayTemp4,SysBYTETempA
	movlw	32
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysTemp1,W,BANKED
	movwf	SysTemp4,BANKED
	andwf	SysTemp2,W,BANKED
	movwf	SysTemp3,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF165
;If EthFrame(TCP_RxData + 4) = 47 Then
	lfsr	0,ETHFRAME
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	4
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	47
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF170
;HttpPathChar = EthFrame(TCP_RxData + 5)
	lfsr	0,ETHFRAME
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	5
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,HTTPPATHCHAR
;HttpPathNext = 0
	banksel	HTTPPATHNEXT
	clrf	HTTPPATHNEXT,BANKED
;If TCP_RxLength >= 7 Then HttpPathNext = EthFrame(TCP_RxData + 6)
	movff	TCP_RXLENGTH,SysWORDTempA
	movff	TCP_RXLENGTH_H,SysWORDTempA_H
	movlw	7
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF171
;If TCP_RxLength >= 7 Then HttpPathNext = EthFrame(TCP_RxData + 6)
	lfsr	0,ETHFRAME
	banksel	TCP_RXDATA
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	6
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,HTTPPATHNEXT
;If TCP_RxLength >= 7 Then HttpPathNext = EthFrame(TCP_RxData + 6)
ENDIF171
;Slash then space is HttpPathChar 0; slash, letter, space is one letter; slash, t, digit, space an action
;If HttpPathChar = 32 Then
	movlw	32
	banksel	HTTPPATHCHAR
	subwf	HTTPPATHCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF172
;HttpPathChar = 0
	clrf	HTTPPATHCHAR,BANKED
;HttpPathNext = 32
	movlw	32
	movwf	HTTPPATHNEXT,BANKED
;End If
ENDIF172
;If HttpPathNext = 32 Then
	movlw	32
	subwf	HTTPPATHNEXT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF173
;HTTP_PageNo = HTTP_Route(HttpPathChar)
	movff	HTTPPATHCHAR,PATHCHAR
	banksel	0
	call	FN_HTTP_ROUTE5
	movff	SYSHTTP_ROUTEBYTE,HTTP_PAGENO
;If HTTP_PageNo <> 0 Then HTTP_Reply = HTTP_REPLY_PAGE
	banksel	HTTP_PAGENO
	movf	HTTP_PAGENO,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF175
;If HTTP_PageNo <> 0 Then HTTP_Reply = HTTP_REPLY_PAGE
	movlw	1
	movwf	HTTP_REPLY,BANKED
;If HTTP_PageNo <> 0 Then HTTP_Reply = HTTP_REPLY_PAGE
ENDIF175
;End If
ENDIF173
;If HttpPathChar = 116 Then
	movlw	116
	subwf	HTTPPATHCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF174
;If TCP_RxLength >= 8 Then
	movff	TCP_RXLENGTH,SysWORDTempA
	movff	TCP_RXLENGTH_H,SysWORDTempA_H
	movlw	8
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF176
;If HttpPathNext >= 48 And HttpPathNext <= 57 Then
	movff	HTTPPATHNEXT,SysBYTETempA
	movlw	48
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPLESSTHAN
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	HTTPPATHNEXT,SysBYTETempB
	movlw	57
	movwf	SysBYTETempA,ACCESS
	call	SYSCOMPLESSTHAN
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF177
;If EthFrame(TCP_RxData + 7) = 32 Then HTTP_Reply = HTTP_REPLY_REDIRECT
	lfsr	0,ETHFRAME
	movf	TCP_RXDATA,W,BANKED
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movf	TCP_RXDATA_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	7
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	32
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF178
;If EthFrame(TCP_RxData + 7) = 32 Then HTTP_Reply = HTTP_REPLY_REDIRECT
	movlw	3
	banksel	HTTP_REPLY
	movwf	HTTP_REPLY,BANKED
;If EthFrame(TCP_RxData + 7) = 32 Then HTTP_Reply = HTTP_REPLY_REDIRECT
ENDIF178
;End If
ENDIF177
;End If
ENDIF176
;End If
ENDIF174
;End If
ENDIF170
;End If
ENDIF165
;End If
ENDIF162
;HTTP/1.0: the connection closes after the reply
;If HTTP_Reply = HTTP_REPLY_PAGE Then
	banksel	HTTP_REPLY
	decf	HTTP_REPLY,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF163
;Stat_HttpPages++
	banksel	STAT_HTTPPAGES
	incf	STAT_HTTPPAGES,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_HTTPPAGES_H,F,BANKED
;HTTP_Json = HTTP_PageType(HTTP_PageNo)
	movff	HTTP_PAGENO,PAGENO
	banksel	0
	rcall	FN_HTTP_PAGETYPE8
	movff	SYSHTTP_PAGETYPEBYTE,HTTP_JSON
;HTTP_HeadLength = HTTP_HEADER_LENGTH
	movlw	63
	banksel	HTTP_HEADLENGTH
	movwf	HTTP_HEADLENGTH,BANKED
	clrf	HTTP_HEADLENGTH_H,BANKED
;If HTTP_Json = HTTP_TYPE_JSON Then HTTP_HeadLength = HTTP_JSON_HEADER_LENGTH
	decf	HTTP_JSON,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF166
;If HTTP_Json = HTTP_TYPE_JSON Then HTTP_HeadLength = HTTP_JSON_HEADER_LENGTH
	movlw	95
	movwf	HTTP_HEADLENGTH,BANKED
	clrf	HTTP_HEADLENGTH_H,BANKED
;If HTTP_Json = HTTP_TYPE_JSON Then HTTP_HeadLength = HTTP_JSON_HEADER_LENGTH
ENDIF166
;HTTP_UpdateValues HTTP_PageNo
	movff	HTTP_PAGENO,PAGENO
	banksel	0
	call	HTTP_UPDATEVALUES9
;Each live value (a 0 byte) is sent as 3 characters
;HttpLength = HTTP_PageLength(HTTP_PageNo)
	movff	HTTP_PAGENO,PAGENO
	rcall	FN_HTTP_PAGELENGTH6
	movff	SYSHTTP_PAGELENGTHWORD,HTTPLENGTH
	movff	SYSHTTP_PAGELENGTHWORD_H,HTTPLENGTH_H
;HttpValues = 0
	banksel	HTTPVALUES
	clrf	HTTPVALUES,BANKED
	clrf	HTTPVALUES_H,BANKED
;For HttpLenIndex = 1 To HttpLength
;Legacy method
	clrf	HTTPLENINDEX,BANKED
	clrf	HTTPLENINDEX_H,BANKED
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	movff	HTTPLENGTH,SysWORDTempA
	movff	HTTPLENGTH_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd13
SysForLoop13
	banksel	HTTPLENINDEX
	incf	HTTPLENINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTPLENINDEX_H,F,BANKED
;If HTTP_PageByte(HTTP_PageNo, HttpLenIndex) = 0 Then HttpValues++
	movff	HTTP_PAGENO,PAGENO
	movff	HTTPLENINDEX,PAGEINDEX
	movff	HTTPLENINDEX_H,PAGEINDEX_H
	banksel	0
	rcall	FN_HTTP_PAGEBYTE7
	banksel	SYSHTTP_PAGEBYTEBYTE
	movf	SYSHTTP_PAGEBYTEBYTE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF168
;If HTTP_PageByte(HTTP_PageNo, HttpLenIndex) = 0 Then HttpValues++
	incf	HTTPVALUES,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	HTTPVALUES_H,F,BANKED
;If HTTP_PageByte(HTTP_PageNo, HttpLenIndex) = 0 Then HttpValues++
ENDIF168
;Next
	movff	HTTPLENINDEX,SysWORDTempA
	movff	HTTPLENINDEX_H,SysWORDTempA_H
	movff	HTTPLENGTH,SysWORDTempB
	movff	HTTPLENGTH_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop13
SysForLoopEnd13
;TCP_SendStream HTTP_HeadLength + HttpLength + HttpValues * 2, 1
	movff	HTTPVALUES,SysWORDTempA
	movff	HTTPVALUES_H,SysWORDTempA_H
	movlw	2
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSMULTSUB16
	banksel	HTTPLENGTH
	movf	HTTPLENGTH,W,BANKED
	addwf	HTTP_HEADLENGTH,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	HTTPLENGTH_H
	movf	HTTPLENGTH_H,W,BANKED
	addwfc	HTTP_HEADLENGTH_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movf	SysWORDTempX,W,ACCESS
	addwf	SysTemp2,W,BANKED
	movwf	TCPSTREAMLENGTH,BANKED
	movf	SysWORDTempX_H,W,ACCESS
	addwfc	SysTemp2_H,W,BANKED
	movwf	TCPSTREAMLENGTH_H,BANKED
	movlw	1
	movwf	TCPSTREAMCLOSE,BANKED
	banksel	0
	call	TCP_SENDSTREAM
;Exit Sub
	return
;End If
ENDIF163
;If HTTP_Reply = HTTP_REPLY_REDIRECT Then
	movlw	3
	subwf	HTTP_REPLY,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF164
;Stat_HttpActions++
	banksel	STAT_HTTPACTIONS
	incf	STAT_HTTPACTIONS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_HTTPACTIONS_H,F,BANKED
;HTTP_Action HttpPathNext - 48
	movlw	48
	banksel	HTTPPATHNEXT
	subwf	HTTPPATHNEXT,W,BANKED
	movwf	ACTIONNO,ACCESS
	banksel	0
	rcall	HTTP_ACTION15
;TCP_SendStream HTTP_REDIRECT_LENGTH, 1
	movlw	54
	banksel	TCPSTREAMLENGTH
	movwf	TCPSTREAMLENGTH,BANKED
	clrf	TCPSTREAMLENGTH_H,BANKED
	movlw	1
	movwf	TCPSTREAMCLOSE,BANKED
	banksel	0
	call	TCP_SENDSTREAM
;Exit Sub
	return
;End If
ENDIF164
;Stat_HttpNotFound++
	banksel	STAT_HTTPNOTFOUND
	incf	STAT_HTTPNOTFOUND,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_HTTPNOTFOUND_H,F,BANKED
;Back to the dashboard: the 302 reply (HTTP_FillData sends HTTP_Header302), no action
;HTTP_Reply = HTTP_REPLY_REDIRECT
	movlw	3
	banksel	HTTP_REPLY
	movwf	HTTP_REPLY,BANKED
;TCP_SendStream HTTP_REDIRECT_LENGTH, 1
	movlw	54
	banksel	TCPSTREAMLENGTH
	movwf	TCPSTREAMLENGTH,BANKED
	clrf	TCPSTREAMLENGTH_H,BANKED
	movlw	1
	movwf	TCPSTREAMCLOSE,BANKED
	banksel	0
	call	TCP_SENDSTREAM
;Exit Sub
	return
;TCP_SendStream HTTP_NOT_FOUND_LENGTH, 1
	movlw	45
	banksel	TCPSTREAMLENGTH
	movwf	TCPSTREAMLENGTH,BANKED
	clrf	TCPSTREAMLENGTH_H,BANKED
	movlw	1
	movwf	TCPSTREAMCLOSE,BANKED
	banksel	0
	goto	TCP_SENDSTREAM

;********************************************************************************

HTTP_HEADER200
	movlw	64
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHTTP_HEADER200
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHTTP_HEADER200
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHTTP_HEADER200
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHTTP_HEADER200
	db	63,72,84,84,80,47,49,46,48,32,50,48,48,32,79,75,13,10,67,111,110,116,101,110
	db	116,45,84,121,112,101,58,32,116,101,120,116,47,104,116,109,108,13,10,67,111,110
	db	110,101,99,116,105,111,110,58,32,99,108,111,115,101,13,10,13,10

;********************************************************************************

HTTP_HEADER302
	movlw	55
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHTTP_HEADER302
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHTTP_HEADER302
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHTTP_HEADER302
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHTTP_HEADER302
	db	54,72,84,84,80,47,49,46,48,32,51,48,50,32,70,111,117,110,100,13,10,76,111,99,97,116
	db	105,111,110,58,32,47,13,10,67,111,110,110,101,99,116,105,111,110,58,32,99,108
	db	111,115,101,13,10,13,10

;********************************************************************************

HTTP_HEADER404
	movlw	46
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHTTP_HEADER404
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHTTP_HEADER404
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHTTP_HEADER404
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHTTP_HEADER404
	db	45,72,84,84,80,47,49,46,48,32,52,48,52,32,78,111,116,32,70,111,117,110,100,13
	db	10,67,111,110,110,101,99,116,105,111,110,58,32,99,108,111,115,101,13,10,13,10

;********************************************************************************

HTTP_HEADERJSON
	movlw	96
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEHTTP_HEADERJSON
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEHTTP_HEADERJSON
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEHTTP_HEADERJSON
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEHTTP_HEADERJSON
	db	95,72,84,84,80,47,49,46,48,32,50,48,48,32,79,75,13,10,67,111,110,116,101,110
	db	116,45,84,121,112,101,58,32,97,112,112,108,105,99,97,116,105,111,110,47,106,115
	db	111,110,13,10,67,97,99,104,101,45,67,111,110,116,114,111,108,58,32,110,111,45
	db	115,116,111,114,101,13,10,67,111,110,110,101,99,116,105,111,110,58,32,99,108,111
	db	115,101,13,10,13,10

;********************************************************************************

;Source: ENC28J60_HTTP.h (95)
HTTP_INIT
;RAM is not cleared at reset
;HTTP_Reply = 0
	banksel	HTTP_REPLY
	clrf	HTTP_REPLY,BANKED
;HTTP_PageNo = 0
	clrf	HTTP_PAGENO,BANKED
;Stat_HttpPages = 0
	banksel	STAT_HTTPPAGES
	clrf	STAT_HTTPPAGES,BANKED
	clrf	STAT_HTTPPAGES_H,BANKED
;Stat_HttpNotFound = 0
	clrf	STAT_HTTPNOTFOUND,BANKED
	clrf	STAT_HTTPNOTFOUND_H,BANKED
;Stat_HttpActions = 0
	clrf	STAT_HTTPACTIONS,BANKED
	clrf	STAT_HTTPACTIONS_H,BANKED
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:WORD:, Source: WIZNET_18F47Q43_W5200-8.gcb (500)
FN_HTTP_PAGEBYTE7
;Byte PageIndex (from 1) of the page
;Dim PageByte As Byte
;PageByte = 32
	movlw	32
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;If PageNo = PAGE_HOME Then
	decf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF389
;The dashboard is in two tables: PageHome1, then PageHome2
;If PageIndex <= PageHome_Size1 Then
	movff	PAGEINDEX,SysWORDTempB
	movff	PAGEINDEX_H,SysWORDTempB_H
	movlw	228
	movwf	SysWORDTempA,ACCESS
	movlw	7
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE393_1
;ReadTable PageHome1, PageIndex, PageByte
	movff	PAGEINDEX,SYSSTRINGA
	movff	PAGEINDEX_H,SYSSTRINGA_H
	call	PAGEHOME1
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;Else
	bra	ENDIF393
ELSE393_1
;ReadTable PageHome2, PageIndex - PageHome_Size1, PageByte
	movlw	228
	banksel	PAGEINDEX
	subwf	PAGEINDEX,W,BANKED
	movwf	SYSSTRINGA,ACCESS
	movlw	7
	subwfb	PAGEINDEX_H,W,BANKED
	movwf	SYSSTRINGA_H,ACCESS
	banksel	0
	call	PAGEHOME2
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;End If
ENDIF393
;End If
ENDIF389
;If PageNo = PAGE_CONFIG Then
	movlw	2
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF390
;The page is in three tables, one after the other: PageConfig1 to PageConfig3
;If PageIndex <= PageConfig_Size1 Then
	movff	PAGEINDEX,SysWORDTempB
	movff	PAGEINDEX_H,SysWORDTempB_H
	movlw	224
	movwf	SysWORDTempA,ACCESS
	movlw	7
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE394_1
;ReadTable PageConfig1, PageIndex, PageByte
	movff	PAGEINDEX,SYSSTRINGA
	movff	PAGEINDEX_H,SYSSTRINGA_H
	call	PAGECONFIG1
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;Else
	bra	ENDIF394
ELSE394_1
;PageIndex = PageIndex - PageConfig_Size1
	movlw	224
	banksel	PAGEINDEX
	subwf	PAGEINDEX,F,BANKED
	movlw	7
	subwfb	PAGEINDEX_H,F,BANKED
;If PageIndex <= PageConfig_Size2 Then
	movff	PAGEINDEX,SysWORDTempB
	movff	PAGEINDEX_H,SysWORDTempB_H
	movlw	223
	movwf	SysWORDTempA,ACCESS
	movlw	7
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE396_1
;ReadTable PageConfig2, PageIndex, PageByte
	movff	PAGEINDEX,SYSSTRINGA
	movff	PAGEINDEX_H,SYSSTRINGA_H
	call	PAGECONFIG2
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;Else
	bra	ENDIF396
ELSE396_1
;ReadTable PageConfig3, PageIndex - PageConfig_Size2, PageByte
	movlw	223
	banksel	PAGEINDEX
	subwf	PAGEINDEX,W,BANKED
	movwf	SYSSTRINGA,ACCESS
	banksel	0
	call	PAGECONFIG3
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;End If
ENDIF396
;End If
ENDIF394
;End If
ENDIF390
;If PageNo = PAGE_VALUES Then ReadTable PageValues, PageIndex, PageByte
	movlw	3
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF391
;If PageNo = PAGE_VALUES Then ReadTable PageValues, PageIndex, PageByte
	movff	PAGEINDEX,SYSSTRINGA
	banksel	0
	call	PAGEVALUES
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;If PageNo = PAGE_VALUES Then ReadTable PageValues, PageIndex, PageByte
ENDIF391
;If PageNo = PAGE_SOLUTION Then
	movlw	4
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF392
;The page is in three tables, one after the other: PageSolution1 to PageSolution3
;If PageIndex <= PageSolution_Size1 Then
	movff	PAGEINDEX,SysWORDTempB
	movff	PAGEINDEX_H,SysWORDTempB_H
	movlw	227
	movwf	SysWORDTempA,ACCESS
	movlw	7
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE395_1
;ReadTable PageSolution1, PageIndex, PageByte
	movff	PAGEINDEX,SYSSTRINGA
	movff	PAGEINDEX_H,SYSSTRINGA_H
	call	PAGESOLUTION1
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;Else
	bra	ENDIF395
ELSE395_1
;PageIndex = PageIndex - PageSolution_Size1
	movlw	227
	banksel	PAGEINDEX
	subwf	PAGEINDEX,F,BANKED
	movlw	7
	subwfb	PAGEINDEX_H,F,BANKED
;If PageIndex <= PageSolution_Size2 Then
	movff	PAGEINDEX,SysWORDTempB
	movff	PAGEINDEX_H,SysWORDTempB_H
	movlw	220
	movwf	SysWORDTempA,ACCESS
	movlw	7
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE397_1
;ReadTable PageSolution2, PageIndex, PageByte
	movff	PAGEINDEX,SYSSTRINGA
	movff	PAGEINDEX_H,SYSSTRINGA_H
	call	PAGESOLUTION2
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;Else
	bra	ENDIF397
ELSE397_1
;ReadTable PageSolution3, PageIndex - PageSolution_Size2, PageByte
	movlw	220
	banksel	PAGEINDEX
	subwf	PAGEINDEX,W,BANKED
	movwf	SYSSTRINGA,ACCESS
	banksel	0
	call	PAGESOLUTION3
	banksel	PAGEBYTE
	movwf	PAGEBYTE,BANKED
;End If
ENDIF397
;End If
ENDIF395
;End If
ENDIF392
;HTTP_PageByte = PageByte
	movff	PAGEBYTE,HTTP_PAGEBYTE
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:, Source: WIZNET_18F47Q43_W5200-8.gcb (489)
FN_HTTP_PAGELENGTH6
;The page's length in bytes: the sizes the converter wrote, or element 0 of a table (its length)
;Dim PageLength As Word
;PageLength = 0
	banksel	PAGELENGTH
	clrf	PAGELENGTH,BANKED
	clrf	PAGELENGTH_H,BANKED
;If PageNo = PAGE_HOME Then PageLength = PageHome_Size1 + PageHome_Size2
	decf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF385
;If PageNo = PAGE_HOME Then PageLength = PageHome_Size1 + PageHome_Size2
	movlw	11
	movwf	PAGELENGTH,BANKED
	movlw	14
	movwf	PAGELENGTH_H,BANKED
;If PageNo = PAGE_HOME Then PageLength = PageHome_Size1 + PageHome_Size2
ENDIF385
;If PageNo = PAGE_CONFIG Then PageLength = PageConfig_Size1 + PageConfig_Size2 + PageConfig_Size3
	movlw	2
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF386
;If PageNo = PAGE_CONFIG Then PageLength = PageConfig_Size1 + PageConfig_Size2 + PageConfig_Size3
	movlw	17
	movwf	PAGELENGTH,BANKED
	movlw	16
	movwf	PAGELENGTH_H,BANKED
;If PageNo = PAGE_CONFIG Then PageLength = PageConfig_Size1 + PageConfig_Size2 + PageConfig_Size3
ENDIF386
;If PageNo = PAGE_VALUES Then ReadTable PageValues, 0, PageLength
	movlw	3
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF387
;If PageNo = PAGE_VALUES Then ReadTable PageValues, 0, PageLength
	movlw	73
	movwf	PAGELENGTH,BANKED
	clrf	PAGELENGTH_H,BANKED
;If PageNo = PAGE_VALUES Then ReadTable PageValues, 0, PageLength
ENDIF387
;If PageNo = PAGE_SOLUTION Then PageLength = PageSolution_Size1 + PageSolution_Size2 + PageSolution_Size3
	movlw	4
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF388
;If PageNo = PAGE_SOLUTION Then PageLength = PageSolution_Size1 + PageSolution_Size2 + PageSolution_Size3
	movlw	116
	movwf	PAGELENGTH,BANKED
	movlw	16
	movwf	PAGELENGTH_H,BANKED
;If PageNo = PAGE_SOLUTION Then PageLength = PageSolution_Size1 + PageSolution_Size2 + PageSolution_Size3
ENDIF388
;HTTP_PageLength = PageLength
	movff	PAGELENGTH,HTTP_PAGELENGTH
	movff	PAGELENGTH_H,HTTP_PAGELENGTH_H
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:, Source: WIZNET_18F47Q43_W5200-8.gcb (542)
FN_HTTP_PAGETYPE8
;HTTP_PageType = HTTP_TYPE_HTML
	banksel	HTTP_PAGETYPE
	clrf	HTTP_PAGETYPE,BANKED
;If PageNo = PAGE_VALUES Then HTTP_PageType = HTTP_TYPE_JSON
	movlw	3
	banksel	PAGENO
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF398
;If PageNo = PAGE_VALUES Then HTTP_PageType = HTTP_TYPE_JSON
	movlw	1
	banksel	HTTP_PAGETYPE
	movwf	HTTP_PAGETYPE,BANKED
;If PageNo = PAGE_VALUES Then HTTP_PageType = HTTP_TYPE_JSON
ENDIF398
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:BYTE:, Source: WIZNET_18F47Q43_W5200-8.gcb (589)
FN_HTTP_PAGEVALUE11
;Value ValueNo of the page: the n-th "_GCB_BYTE" line of the .htm (or the n-th 0 of PageValues).
;Dashboard and values page: 1 AN2, 2 AN3, 3 request, 4 PORTB, 5 PORTD (taken in HTTP_UpdateValues);
;6-12 the time; dashboard only: 13-24 the chip name (one character each, space after the end).
;Configuration page, in the order of PageConfig.htm: 1-11 the module switches ICMP to STATS, 12-15 IP,
;16-19 mask, 20-23 gateway, 24-27 DNS server, 28-33 MAC, 34 = 1 for a DHCP lease, 35 the MQTT switch,
;36 the console switch (0 headless, 1 serial, 2 TCP terminal), 37 the serial-to-UDP switch
;If PageNo = PAGE_SOLUTION Then
	movlw	4
	banksel	PAGENO
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF402
;HTTP_PageValue = SolutionValue(ValueNo)
	movff	VALUENO,SOLVALUENO
	banksel	0
	call	FN_SOLUTIONVALUE
	movff	SOLUTIONVALUE,HTTP_PAGEVALUE
;Exit Function
	return
;End If
ENDIF402
;If PageNo <> PAGE_CONFIG Then
	movlw	2
	subwf	PAGENO,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF403
;Dashboard value 25: the MQTT switch (the page's Auto Update starts on when MQTT is in)
;If ValueNo = 25 Then
	movlw	25
	banksel	VALUENO
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF404
;HTTP_PageValue = STACK_MQTT
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF404
;If ValueNo > 12 Then
	movf	VALUENO,W,BANKED
	sublw	12
	btfsc	STATUS, C,ACCESS
	bra	ENDIF405
;HTTP_PageValue = FwChar(RigName, ValueNo - 12)
	movlw	low RIGNAME
	movwf	SysFWTEXTHandler,BANKED
	movlw	high RIGNAME
	movwf	SysFWTEXTHandler_H,BANKED
	movlw	12
	subwf	VALUENO,W,BANKED
	banksel	FWINDEX
	movwf	FWINDEX,BANKED
	banksel	0
	call	FN_FWCHAR
	movff	FWCHAR,HTTP_PAGEVALUE
;Exit Function
	return
;End If
ENDIF405
;HTTP_PageValue = PageValue(ValueNo)
	lfsr	0,PAGEVALUE
	movf	VALUENO,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,HTTP_PAGEVALUE
;Exit Function
	banksel	0
	return
;End If
ENDIF403
;HTTP_PageValue = 0
	banksel	HTTP_PAGEVALUE
	clrf	HTTP_PAGEVALUE,BANKED
;Select Case ValueNo
;Case 1: HTTP_PageValue = STACK_ICMP
SysSelect7Case1
	banksel	VALUENO
	decf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case2
;Case 1: HTTP_PageValue = STACK_ICMP
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 2: HTTP_PageValue = STACK_PING
	bra	SysSelectEnd7
SysSelect7Case2
	movlw	2
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case3
;Case 2: HTTP_PageValue = STACK_PING
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 3: HTTP_PageValue = STACK_UDP
	bra	SysSelectEnd7
SysSelect7Case3
	movlw	3
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case4
;Case 3: HTTP_PageValue = STACK_UDP
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 4: HTTP_PageValue = STACK_UDP_ECHO
	bra	SysSelectEnd7
SysSelect7Case4
	movlw	4
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case5
;Case 4: HTTP_PageValue = STACK_UDP_ECHO
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 5: HTTP_PageValue = STACK_SYSLOG
	bra	SysSelectEnd7
SysSelect7Case5
	movlw	5
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case6
;Case 5: HTTP_PageValue = STACK_SYSLOG
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 6: HTTP_PageValue = STACK_SNTP
	bra	SysSelectEnd7
SysSelect7Case6
	movlw	6
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case7
;Case 6: HTTP_PageValue = STACK_SNTP
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 7: HTTP_PageValue = STACK_DHCP
	bra	SysSelectEnd7
SysSelect7Case7
	movlw	7
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case8
;Case 7: HTTP_PageValue = STACK_DHCP
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 8: HTTP_PageValue = STACK_DNS
	bra	SysSelectEnd7
SysSelect7Case8
	movlw	8
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case9
;Case 8: HTTP_PageValue = STACK_DNS
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 9: HTTP_PageValue = STACK_TCP
	bra	SysSelectEnd7
SysSelect7Case9
	movlw	9
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case10
;Case 9: HTTP_PageValue = STACK_TCP
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 10: HTTP_PageValue = STACK_HTTP
	bra	SysSelectEnd7
SysSelect7Case10
	movlw	10
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case11
;Case 10: HTTP_PageValue = STACK_HTTP
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 11: HTTP_PageValue = STACK_STATS
	bra	SysSelectEnd7
SysSelect7Case11
	movlw	11
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case12
;Case 11: HTTP_PageValue = STACK_STATS
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 12: HTTP_PageValue = Net_IP1
	bra	SysSelectEnd7
SysSelect7Case12
	movlw	12
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case13
;Case 12: HTTP_PageValue = Net_IP1
	movff	NET_IP1,HTTP_PAGEVALUE
;Case 13: HTTP_PageValue = Net_IP2
	bra	SysSelectEnd7
SysSelect7Case13
	movlw	13
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case14
;Case 13: HTTP_PageValue = Net_IP2
	movff	NET_IP2,HTTP_PAGEVALUE
;Case 14: HTTP_PageValue = Net_IP3
	bra	SysSelectEnd7
SysSelect7Case14
	movlw	14
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case15
;Case 14: HTTP_PageValue = Net_IP3
	movff	NET_IP3,HTTP_PAGEVALUE
;Case 15: HTTP_PageValue = Net_IP4
	bra	SysSelectEnd7
SysSelect7Case15
	movlw	15
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case16
;Case 15: HTTP_PageValue = Net_IP4
	movff	NET_IP4,HTTP_PAGEVALUE
;Case 16: HTTP_PageValue = Net_Mask1
	bra	SysSelectEnd7
SysSelect7Case16
	movlw	16
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case17
;Case 16: HTTP_PageValue = Net_Mask1
	movff	NET_MASK1,HTTP_PAGEVALUE
;Case 17: HTTP_PageValue = Net_Mask2
	bra	SysSelectEnd7
SysSelect7Case17
	movlw	17
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case18
;Case 17: HTTP_PageValue = Net_Mask2
	movff	NET_MASK2,HTTP_PAGEVALUE
;Case 18: HTTP_PageValue = Net_Mask3
	bra	SysSelectEnd7
SysSelect7Case18
	movlw	18
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case19
;Case 18: HTTP_PageValue = Net_Mask3
	movff	NET_MASK3,HTTP_PAGEVALUE
;Case 19: HTTP_PageValue = Net_Mask4
	bra	SysSelectEnd7
SysSelect7Case19
	movlw	19
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case20
;Case 19: HTTP_PageValue = Net_Mask4
	movff	NET_MASK4,HTTP_PAGEVALUE
;Case 20: HTTP_PageValue = Net_Gateway1
	bra	SysSelectEnd7
SysSelect7Case20
	movlw	20
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case21
;Case 20: HTTP_PageValue = Net_Gateway1
	movff	NET_GATEWAY1,HTTP_PAGEVALUE
;Case 21: HTTP_PageValue = Net_Gateway2
	bra	SysSelectEnd7
SysSelect7Case21
	movlw	21
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case22
;Case 21: HTTP_PageValue = Net_Gateway2
	movff	NET_GATEWAY2,HTTP_PAGEVALUE
;Case 22: HTTP_PageValue = Net_Gateway3
	bra	SysSelectEnd7
SysSelect7Case22
	movlw	22
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case23
;Case 22: HTTP_PageValue = Net_Gateway3
	movff	NET_GATEWAY3,HTTP_PAGEVALUE
;Case 23: HTTP_PageValue = Net_Gateway4
	bra	SysSelectEnd7
SysSelect7Case23
	movlw	23
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case24
;Case 23: HTTP_PageValue = Net_Gateway4
	movff	NET_GATEWAY4,HTTP_PAGEVALUE
;Case 24: HTTP_PageValue = DNS_ServerIP1
	bra	SysSelectEnd7
SysSelect7Case24
	movlw	24
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case25
;Case 24: HTTP_PageValue = DNS_ServerIP1
	movff	DNS_SERVERIP1,HTTP_PAGEVALUE
;Case 25: HTTP_PageValue = DNS_ServerIP2
	bra	SysSelectEnd7
SysSelect7Case25
	movlw	25
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case26
;Case 25: HTTP_PageValue = DNS_ServerIP2
	movff	DNS_SERVERIP2,HTTP_PAGEVALUE
;Case 26: HTTP_PageValue = DNS_ServerIP3
	bra	SysSelectEnd7
SysSelect7Case26
	movlw	26
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case27
;Case 26: HTTP_PageValue = DNS_ServerIP3
	movff	DNS_SERVERIP3,HTTP_PAGEVALUE
;Case 27: HTTP_PageValue = DNS_ServerIP4
	bra	SysSelectEnd7
SysSelect7Case27
	movlw	27
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case28
;Case 27: HTTP_PageValue = DNS_ServerIP4
	movff	DNS_SERVERIP4,HTTP_PAGEVALUE
;Case 28: HTTP_PageValue = MY_MAC1
	bra	SysSelectEnd7
SysSelect7Case28
	movlw	28
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case29
;Case 28: HTTP_PageValue = MY_MAC1
	banksel	HTTP_PAGEVALUE
	clrf	HTTP_PAGEVALUE,BANKED
;Case 29: HTTP_PageValue = MY_MAC2
	bra	SysSelectEnd7
SysSelect7Case29
	movlw	29
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case30
;Case 29: HTTP_PageValue = MY_MAC2
	movlw	30
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 30: HTTP_PageValue = MY_MAC3
	bra	SysSelectEnd7
SysSelect7Case30
	movlw	30
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case31
;Case 30: HTTP_PageValue = MY_MAC3
	movlw	192
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 31: HTTP_PageValue = MY_MAC4
	bra	SysSelectEnd7
SysSelect7Case31
	movlw	31
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case32
;Case 31: HTTP_PageValue = MY_MAC4
	banksel	HTTP_PAGEVALUE
	clrf	HTTP_PAGEVALUE,BANKED
;Case 32: HTTP_PageValue = MY_MAC5
	bra	SysSelectEnd7
SysSelect7Case32
	movlw	32
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case33
;Case 32: HTTP_PageValue = MY_MAC5
	banksel	HTTP_PAGEVALUE
	clrf	HTTP_PAGEVALUE,BANKED
;Case 33: HTTP_PageValue = MY_MAC6
	bra	SysSelectEnd7
SysSelect7Case33
	movlw	33
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case34
;Case 33: HTTP_PageValue = MY_MAC6
	movlw	8
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 34: HTTP_PageValue = DHCP_Bound
	bra	SysSelectEnd7
SysSelect7Case34
	movlw	34
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case35
;Case 34: HTTP_PageValue = DHCP_Bound
	movff	DHCP_BOUND,HTTP_PAGEVALUE
;Case 35: HTTP_PageValue = STACK_MQTT
	bra	SysSelectEnd7
SysSelect7Case35
	movlw	35
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case36
;Case 35: HTTP_PageValue = STACK_MQTT
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 36: HTTP_PageValue = STACK_CONSOLE
	bra	SysSelectEnd7
SysSelect7Case36
	movlw	36
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect7Case37
;Case 36: HTTP_PageValue = STACK_CONSOLE
	movlw	1
	banksel	HTTP_PAGEVALUE
	movwf	HTTP_PAGEVALUE,BANKED
;Case 37: HTTP_PageValue = STACK_SERIAL_UDP
	bra	SysSelectEnd7
SysSelect7Case37
	movlw	37
	subwf	VALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelectEnd7
;Case 37: HTTP_PageValue = STACK_SERIAL_UDP
	banksel	HTTP_PAGEVALUE
	clrf	HTTP_PAGEVALUE,BANKED
;End Select
SysSelectEnd7
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_HTTP.h (292)
HTTP_PRINTSTATS
;CONSOLE_Print "HTTP pages " : CONSOLE_Number Stat_HttpPages
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable127
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable127
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable127
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "HTTP pages " : CONSOLE_Number Stat_HttpPages
	movff	STAT_HTTPPAGES,CONVALUE
	movff	STAT_HTTPPAGES_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  not found " : CONSOLE_Number Stat_HttpNotFound
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable128
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable128
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable128
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  not found " : CONSOLE_Number Stat_HttpNotFound
	movff	STAT_HTTPNOTFOUND,CONVALUE
	movff	STAT_HTTPNOTFOUND_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  actions " : CONSOLE_Number Stat_HttpActions
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable129
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable129
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable129
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  actions " : CONSOLE_Number Stat_HttpActions
	movff	STAT_HTTPACTIONS,CONVALUE
	movff	STAT_HTTPACTIONS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Overloaded signature: BYTE:, Source: WIZNET_18F47Q43_W5200-8.gcb (480)
FN_HTTP_ROUTE5
;"/" dashboard, "/c" configuration, "/s" solution (firmware, time), "/v" values; anything else 404
;HTTP_Route = 0
	banksel	HTTP_ROUTE
	clrf	HTTP_ROUTE,BANKED
;If PathChar = 0 Then HTTP_Route = PAGE_HOME
	banksel	PATHCHAR
	movf	PATHCHAR,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF381
;If PathChar = 0 Then HTTP_Route = PAGE_HOME
	movlw	1
	banksel	HTTP_ROUTE
	movwf	HTTP_ROUTE,BANKED
;If PathChar = 0 Then HTTP_Route = PAGE_HOME
ENDIF381
;If PathChar = 99 Then HTTP_Route = PAGE_CONFIG
	movlw	99
	banksel	PATHCHAR
	subwf	PATHCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF382
;If PathChar = 99 Then HTTP_Route = PAGE_CONFIG
	movlw	2
	banksel	HTTP_ROUTE
	movwf	HTTP_ROUTE,BANKED
;If PathChar = 99 Then HTTP_Route = PAGE_CONFIG
ENDIF382
;If PathChar = 118 Then HTTP_Route = PAGE_VALUES
	movlw	118
	banksel	PATHCHAR
	subwf	PATHCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF383
;If PathChar = 118 Then HTTP_Route = PAGE_VALUES
	movlw	3
	banksel	HTTP_ROUTE
	movwf	HTTP_ROUTE,BANKED
;If PathChar = 118 Then HTTP_Route = PAGE_VALUES
ENDIF383
;If PathChar = 115 Then HTTP_Route = PAGE_SOLUTION
	movlw	115
	banksel	PATHCHAR
	subwf	PATHCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF384
;If PathChar = 115 Then HTTP_Route = PAGE_SOLUTION
	movlw	4
	banksel	HTTP_ROUTE
	movwf	HTTP_ROUTE,BANKED
;If PathChar = 115 Then HTTP_Route = PAGE_SOLUTION
ENDIF384
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:, Source: WIZNET_18F47Q43_W5200-8.gcb (547)
HTTP_UPDATEVALUES9
;Called once per request: the dashboard values, taken now so that a retransmission repeats them
;RigName = ChipNameStr
	lfsr	1,RIGNAME
	movlw	low StringTable331
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable331
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable331
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
;If PageNo = PAGE_CONFIG Then Exit Sub
	movlw	2
	banksel	PAGENO
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF399
;If PageNo = PAGE_CONFIG Then Exit Sub
	banksel	0
	return
;If PageNo = PAGE_CONFIG Then Exit Sub
ENDIF399
;If PageNo = PAGE_SOLUTION Then
	movlw	4
	subwf	PAGENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF400
;TakeValues
	banksel	0
	call	TAKEVALUES
;FwName = SOURCEFILE
	lfsr	1,FWNAME
	movlw	low StringTable330
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable330
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable330
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
;FwTime = GCBBuildTimeStr
	call	FN_GCBBUILDTIMESTR
	lfsr	1,FWTIME
	lfsr	0,GCBBUILDTIMESTR
	call	SYSCOPYSTRING
;FwBuild = GCBBuildStr
	call	FN_GCBBUILDSTR
	lfsr	1,FWBUILD
	lfsr	0,GCBBUILDSTR
	call	SYSCOPYSTRING
;FwBuildNo = Val(FwBuild)
	movlw	low FWBUILD
	banksel	SYSSYSINSTRINGHANDLER
	movwf	SysSYSINSTRINGHandler,BANKED
	movlw	high FWBUILD
	movwf	SysSYSINSTRINGHandler_H,BANKED
	banksel	0
	call	FN_VAL
	movff	VAL,FWBUILDNO
	movff	VAL_H,FWBUILDNO_H
;Exit Sub
	return
;End If
ENDIF400
;RequestCount++
	incf	REQUESTCOUNT,F,BANKED
;TakeValues
	banksel	0
	goto	TAKEVALUES

;********************************************************************************

;Source: hwspi.h (940)
HWSPITRANSFER
;One byte transfer count
;SPI1TCNTL = 1
	movlw	1
	movwf	SPI1TCNTL,BANKED
;SPI1TXB = SPITxData
	movff	SPITXDATA,SPI1TXB
;wait while SPI1RXIF = SPI_RX_IN_PROGRESS
SysWaitLoop1
	btfss	PIR3,SPI1RXIF,ACCESS
	bra	SysWaitLoop1
;SPIRxData = SPI1RXB
	movff	SPI1RXB,SPIRXDATA
	return

;********************************************************************************

;Source: WIZ_Stack.h (1182)
ICMP_PING
;Sends ICMP_PING_COUNT echo requests and reports each reply or time-out, as ENC28J60_ICMP.h (and a PC's ping)
;Dim PingNo, PingIndex, PingReplied, PingIr As Byte
;Dim PingSeq, PingSize, PingLength As Word
;Dim PingStart, PingTime As Long
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable96
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable96
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable96
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*5
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP1,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP2,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP3,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP4,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print " with " : CONSOLE_Number ICMP_PING_DATA_LENGTH : CONSOLE_Print " bytes of data:" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable97
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable97
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable97
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " with " : CONSOLE_Number ICMP_PING_DATA_LENGTH : CONSOLE_Print " bytes of data:" : CONSOLE_CRLF
	movlw	32
	movwf	CONVALUE,ACCESS
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print " with " : CONSOLE_Number ICMP_PING_DATA_LENGTH : CONSOLE_Print " bytes of data:" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable98
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable98
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable98
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*15
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " with " : CONSOLE_Number ICMP_PING_DATA_LENGTH : CONSOLE_Print " bytes of data:" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;WIZ_Command WIZ_SOCKET_PING, WIZ_CMD_CLOSE
	movlw	6
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	16
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_IR, 0xFF
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	setf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_MR, WIZ_MODE_IPRAW
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	clrf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	3
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_PROTO, 1
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	20
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	1
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Command WIZ_SOCKET_PING, WIZ_CMD_OPEN
	movlw	6
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	1
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_DIPR, PIP1
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	12
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	PIP1,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_DIPR + 1, PIP2
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	13
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	PIP2,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_DIPR + 2, PIP3
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	14
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	PIP3,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_DIPR + 3, PIP4
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	15
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	PIP4,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;PingSeq = Millis()
	call	FN_MILLIS
	movff	MILLIS,PINGSEQ
	movff	MILLIS_H,PINGSEQ_H
;For PingNo = 1 To ICMP_PING_COUNT
;Legacy method
	banksel	PINGNO
	clrf	PINGNO,BANKED
SysForLoop6
	incf	PINGNO,F,BANKED
;Echo request: type 8, code 0, checksum, identifier 0x4743 ("GC"), sequence, data abcd...w repeated
;PingSeq++
	incf	PINGSEQ,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	PINGSEQ_H,F,BANKED
;PingLength = 8 + ICMP_PING_DATA_LENGTH
	movlw	40
	movwf	PINGLENGTH,BANKED
	clrf	PINGLENGTH_H,BANKED
;EthFrame(IP_DATA) = 8 : EthFrame(IP_DATA + 1) = 0
	movlw	8
	banksel	SYSETHFRAME_34
	movwf	SYSETHFRAME_34,BANKED
;EthFrame(IP_DATA) = 8 : EthFrame(IP_DATA + 1) = 0
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(IP_DATA + 2) = 0 : EthFrame(IP_DATA + 3) = 0
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(IP_DATA + 2) = 0 : EthFrame(IP_DATA + 3) = 0
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;EthFrame(IP_DATA + 4) = 0x47 : EthFrame(IP_DATA + 5) = 0x43
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	4
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	71
	movwf	INDF0,ACCESS
;EthFrame(IP_DATA + 4) = 0x47 : EthFrame(IP_DATA + 5) = 0x43
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	5
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	67
	movwf	INDF0,ACCESS
;EthFrame(IP_DATA + 6) = PingSeq_H : EthFrame(IP_DATA + 7) = [byte]PingSeq
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	6
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	PINGSEQ_H,INDF0
;EthFrame(IP_DATA + 6) = PingSeq_H : EthFrame(IP_DATA + 7) = [byte]PingSeq
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	7
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	PINGSEQ,INDF0
;For PingIndex = 0 To ICMP_PING_DATA_LENGTH - 1
;Legacy method
	banksel	PINGINDEX
	setf	PINGINDEX,BANKED
SysForLoop7
	banksel	PINGINDEX
	incf	PINGINDEX,F,BANKED
;EthFrame(IP_DATA + 8 + PingIndex) = 97 + (PingIndex Mod 23)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	8
	addwf	SysTemp1,W,BANKED
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	SysTemp2_H,BANKED
	banksel	PINGINDEX
	movf	PINGINDEX,W,BANKED
	banksel	SYSTEMP2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	PINGINDEX,SysBYTETempA
	movlw	23
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSDIVSUB
	movff	SysBYTETempX,SysTemp3
	movlw	97
	banksel	SYSTEMP3
	addwf	SysTemp3,W,BANKED
	movwf	INDF0,ACCESS
;Next
	movff	PINGINDEX,SysBYTETempA
	movlw	31
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop7
SysForLoopEnd7
;WIZ_IcmpChecksum PingLength
	movff	PINGLENGTH,WIZCKLENGTH
	movff	PINGLENGTH_H,WIZCKLENGTH_H
	call	WIZ_ICMPCHECKSUM
;PingReplied = 0
	banksel	PINGREPLIED
	clrf	PINGREPLIED,BANKED
;PingStart = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,PINGSTART
	movff	MILLIS_H,PINGSTART_H
	movff	MILLIS_U,PINGSTART_U
	movff	MILLIS_E,PINGSTART_E
;WIZ_TxWrite WIZ_SOCKET_PING, IP_DATA, PingLength
	movlw	6
	banksel	WIZTXSOCK
	movwf	WIZTXSOCK,BANKED
	movlw	34
	movwf	WIZTXFROM,BANKED
	clrf	WIZTXFROM_H,BANKED
	movff	PINGLENGTH,WIZTXCOUNT
	movff	PINGLENGTH_H,WIZTXCOUNT_H
	banksel	0
	call	WIZ_TXWRITE
;WIZ_Command WIZ_SOCKET_PING, WIZ_CMD_SEND
	movlw	6
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	32
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;Do
SysDoLoop_S3
;TIMEOUT: the chip found no MAC for the address (no ARP answer)
;PingIr = WIZ_Read(WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_IR)
	movlw	6
	banksel	WIZRDSOCK
	movwf	WIZRDSOCK,BANKED
	movlw	1
	movwf	WIZRDBLK,BANKED
	movlw	2
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	call	FN_WIZ_READ
	movff	WIZ_READ,PINGIR
;If (PingIr And WIZ_IR_TIMEOUT) <> 0 Then Exit Do
	movlw	8
	banksel	PINGIR
	andwf	PINGIR,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If (PingIr And WIZ_IR_TIMEOUT) <> 0 Then Exit Do
	bra	SysDoLoop_E3
;If (PingIr And WIZ_IR_TIMEOUT) <> 0 Then Exit Do
;A datagram: 6-byte header (from address, length), then the ICMP message
;PingSize = WIZ_RxSize(WIZ_SOCKET_PING)
	movlw	6
	banksel	WIZRSSOCK
	movwf	WIZRSSOCK,BANKED
	banksel	0
	call	FN_WIZ_RXSIZE
	movff	WIZ_RXSIZE,PINGSIZE
	movff	WIZ_RXSIZE_H,PINGSIZE_H
;If PingSize >= 6 Then
	movff	PINGSIZE,SysWORDTempA
	movff	PINGSIZE_H,SysWORDTempA_H
	movlw	6
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF128
;WIZ_RxRead WIZ_SOCKET_PING, IP_SRC, 4
	movlw	6
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	26
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	4
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;WIZ_RxRead WIZ_SOCKET_PING, IP_DATA, 2
	movlw	6
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	34
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	2
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;PingSize_H = EthFrame(IP_DATA) : [byte]PingSize = EthFrame(IP_DATA + 1)
	movffl	SYSETHFRAME_34,PINGSIZE_H
;PingSize_H = EthFrame(IP_DATA) : [byte]PingSize = EthFrame(IP_DATA + 1)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,PINGSIZE
;If PingSize > ETH_BUFFER_SIZE - IP_DATA Then
	movff	PINGSIZE,SysWORDTempB
	movff	PINGSIZE_H,SysWORDTempB_H
	movlw	54
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE131_1
;WIZ_RxDiscard WIZ_SOCKET_PING, PingSize
	movlw	6
	banksel	WIZRDSOCK
	movwf	WIZRDSOCK,BANKED
	movff	PINGSIZE,WIZRDCOUNT
	movff	PINGSIZE_H,WIZRDCOUNT_H
	banksel	0
	call	WIZ_RXDISCARD
;Else
	bra	ENDIF131
ELSE131_1
;WIZ_RxRead WIZ_SOCKET_PING, IP_DATA, PingSize
	movlw	6
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	34
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movff	PINGSIZE,WIZRXCOUNT
	movff	PINGSIZE_H,WIZRXCOUNT_H
	banksel	0
	call	WIZ_RXREAD
;Echo reply to our identifier and sequence
;If EthFrame(IP_DATA) = 0 And EthFrame(IP_DATA + 4) = 0x47 And EthFrame(IP_DATA + 5) = 0x43 Then
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	4
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	5
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	movffl	SYSETHFRAME_34,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp2
	movff	SysArrayTemp1,SysBYTETempA
	movlw	71
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp2,SysBYTETempA
	movlw	67
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP2
	movf	SysTemp2,W,BANKED
	andwf	SysTemp3,W,BANKED
	movwf	SysTemp1,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp2,BANKED
	btfss	SysTemp2,0,BANKED
	bra	ENDIF133
;If EthFrame(IP_DATA + 6) = PingSeq_H And EthFrame(IP_DATA + 7) = [byte]PingSeq Then PingReplied = 1
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	6
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	7
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	movff	SysArrayTemp1,SysBYTETempA
	movff	PINGSEQ_H,SysBYTETempB
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp2
	movff	SysArrayTemp2,SysBYTETempA
	movff	PINGSEQ,SysBYTETempB
	call	SYSCOMPEQUAL
	banksel	SYSTEMP2
	movf	SysTemp2,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	ENDIF134
;If EthFrame(IP_DATA + 6) = PingSeq_H And EthFrame(IP_DATA + 7) = [byte]PingSeq Then PingReplied = 1
	movlw	1
	banksel	PINGREPLIED
	movwf	PINGREPLIED,BANKED
;If EthFrame(IP_DATA + 6) = PingSeq_H And EthFrame(IP_DATA + 7) = [byte]PingSeq Then PingReplied = 1
ENDIF134
;End If
ENDIF133
;End If
ENDIF131
;End If
ENDIF128
;PingTime = Millis() - PingStart
	banksel	0
	rcall	FN_MILLIS
	banksel	PINGSTART
	movf	PINGSTART,W,BANKED
	banksel	MILLIS
	subwf	MILLIS,W,BANKED
	banksel	PINGTIME
	movwf	PINGTIME,BANKED
	movf	PINGSTART_H,W,BANKED
	banksel	MILLIS_H
	subwfb	MILLIS_H,W,BANKED
	banksel	PINGTIME_H
	movwf	PINGTIME_H,BANKED
	movf	PINGSTART_U,W,BANKED
	banksel	MILLIS_U
	subwfb	MILLIS_U,W,BANKED
	banksel	PINGTIME_U
	movwf	PINGTIME_U,BANKED
	movf	PINGSTART_E,W,BANKED
	banksel	MILLIS_E
	subwfb	MILLIS_E,W,BANKED
	banksel	PINGTIME_E
	movwf	PINGTIME_E,BANKED
;Loop Until PingReplied = 1 Or PingTime >= ICMP_PING_TIMEOUT_MS
	movff	pingreplied,SysBYTETempA
	movlw	1
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp2
	movff	pingtime,SysLONGTempA
	movff	pingtime_H,SysLONGTempA_H
	movff	pingtime_U,SysLONGTempA_U
	movff	pingtime_E,SysLONGTempA_E
	movlw	232
	movwf	SysLONGTempB,ACCESS
	movlw	3
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSCOMPLESSTHAN32
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP2
	movf	SysTemp2,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	SysDoLoop_S3
SysDoLoop_E3
;WIZ_Write WIZ_SOCKET_PING, WIZ_BLK_REG, WIZ_SN_IR, 0xFF
	movlw	6
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	setf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;If PingReplied = 1 Then
	banksel	PINGREPLIED
	decf	PINGREPLIED,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE129_1
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable99
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable99
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable99
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP1,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP2,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP3,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
	movff	PIP4,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingTime : CONSOLE_Print " ms" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable100
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable100
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable100
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingTime : CONSOLE_Print " ms" : CONSOLE_CRLF
	movff	PINGNO,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingTime : CONSOLE_Print " ms" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable101
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable101
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable101
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingTime : CONSOLE_Print " ms" : CONSOLE_CRLF
	movff	PINGTIME,CONVALUE
	movff	PINGTIME_H,CONVALUE_H
	movff	PINGTIME_U,CONVALUE_U
	movff	PINGTIME_E,CONVALUE_E
	call	CONSOLE_NUMBER
;CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingTime : CONSOLE_Print " ms" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable102
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable102
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable102
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*3
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingTime : CONSOLE_Print " ms" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Else
	bra	ENDIF129
ELSE129_1
;If (PingIr And WIZ_IR_TIMEOUT) <> 0 Then
	movlw	8
	andwf	PINGIR,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE132_1
;CONSOLE_Print "Destination host unreachable (no ARP reply)" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable103
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable103
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable103
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*43
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Destination host unreachable (no ARP reply)" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Else
	bra	ENDIF132
ELSE132_1
;CONSOLE_Print "Request timed out (seq=" : CONSOLE_Number PingNo : CONSOLE_Print ")" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable104
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable104
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable104
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*23
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Request timed out (seq=" : CONSOLE_Number PingNo : CONSOLE_Print ")" : CONSOLE_CRLF
	movff	PINGNO,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "Request timed out (seq=" : CONSOLE_Number PingNo : CONSOLE_Print ")" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable63
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable63
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable63
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Request timed out (seq=" : CONSOLE_Number PingNo : CONSOLE_Print ")" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End If
ENDIF132
;Wait out the rest of the second, as a PC's ping does
;Do While Millis() - PingStart < ICMP_PING_TIMEOUT_MS
SysDoLoop_S4
	rcall	FN_MILLIS
	banksel	PINGSTART
	movf	pingstart,W,BANKED
	banksel	MILLIS
	subwf	millis,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	PINGSTART_H
	movf	pingstart_H,W,BANKED
	banksel	MILLIS_H
	subwfb	millis_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	banksel	PINGSTART_U
	movf	pingstart_U,W,BANKED
	banksel	MILLIS_U
	subwfb	millis_U,W,BANKED
	banksel	SYSTEMP1_U
	movwf	SysTemp1_U,BANKED
	banksel	PINGSTART_E
	movf	pingstart_E,W,BANKED
	banksel	MILLIS_E
	subwfb	millis_E,W,BANKED
	banksel	SYSTEMP1_E
	movwf	SysTemp1_E,BANKED
	movff	SysTemp1,SysLONGTempA
	movff	SysTemp1_H,SysLONGTempA_H
	movff	SysTemp1_U,SysLONGTempA_U
	movff	SysTemp1_E,SysLONGTempA_E
	movlw	232
	movwf	SysLONGTempB,ACCESS
	movlw	3
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN32
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E4
;ENC_Service
	call	ENC_SERVICE
;Loop
	bra	SysDoLoop_S4
SysDoLoop_E4
;End If
ENDIF129
;Next
	movlw	4
	banksel	PINGNO
	subwf	PINGNO,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop6
SysForLoopEnd6
;WIZ_Command WIZ_SOCKET_PING, WIZ_CMD_CLOSE
	movlw	6
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	16
	movwf	WIZCMD,BANKED
	banksel	0
	goto	WIZ_COMMAND

;********************************************************************************

;Source: system.h (211)
INITSYS
;Clear BSR on ChipFamily16 MCUs
;MOVLB 0
	movlb	0
;Default settings for microcontrollers with _OSCCON1_
;Default OSCCON1 typically, NOSC HFINTOSC; NDIV 1 - Common as this simply sets the HFINTOSC
;OSCCON1 = 0x60
	movlw	96
	movwf	OSCCON1,BANKED
;Default value typically, CSWHOLD may proceed; SOSCPWR Low power
;OSCCON3 = 0x00
	clrf	OSCCON3,BANKED
;Default value typically, MFOEN disabled; LFOEN disabled; ADOEN disabled; SOSCEN disabled; EXTOEN disabled; HFOEN disabled
;OSCEN = 0x00
	clrf	OSCEN,BANKED
;Default value
;OSCTUNE = 0x00
	clrf	OSCTUNE,BANKED
;The MCU is a chip family 16
;Section supports many MCUs, 18FxxK40, 18FxxK42 etc that have NDIV3 bit
;OSCCON type is 101
;OSCCON1 = 0x60          // Setting OSCCON1 implies clearing Clear NDIV3:0
	movlw	96
	movwf	OSCCON1,BANKED
;OSCFRQ = 0b00001000  '64mhz
	movlw	8
	movwf	OSCFRQ,BANKED
;_Complete_the_chip_setup_of_BSR_ADCs_ANSEL_and_other_key_setup_registers_or_register_bits
;Clear TBLPTRU on MCUs with this bit as this must be zero
;TBLPTRU = 0
	clrf	TBLPTRU,ACCESS
;Ensure all ports are set for digital I/O and, turn off A/D
;SET ADFM OFF
	banksel	ADCON0
	bcf	ADCON0,ADFM0,BANKED
;Switch off A/D Var(ADCON0)
;SET ADCON0.ADON OFF
	bcf	ADCON0,ADON,BANKED
;ANSELA = 0
	banksel	ANSELA
	clrf	ANSELA,BANKED
;ANSELB = 0
	clrf	ANSELB,BANKED
;ANSELC = 0
	clrf	ANSELC,BANKED
;ANSELD = 0
	clrf	ANSELD,BANKED
;ANSELE = 0
	clrf	ANSELE,BANKED
;Set comparator register bits for many MCUs with register CM2CON0
;C2EN = 0
	banksel	CM2CON0
	bcf	CM2CON0,C2EN,BANKED
;C1EN = 0
	bcf	CM1CON0,C1EN,BANKED
;Turn off all ports
;PORTA = 0
	clrf	PORTA,ACCESS
;PORTB = 0
	clrf	PORTB,ACCESS
;PORTC = 0
	clrf	PORTC,ACCESS
;PORTD = 0
	clrf	PORTD,ACCESS
;PORTE = 0
	clrf	PORTE,ACCESS
;ClearRAM
;Macro Source: system.h (1838)
;No code. User has not included <clearram.h>
	return

;********************************************************************************

;Overloaded signature: BYTE:BYTE:BYTE:, Source: timer.h (1566)
INITTIMER0399
;Equate to      T0CON1 7:5      3:0        T0CON0 3:0
;Assumed for code below Timer0 is 16-bit capable as we have been passed three parameters
;Set prescaler
;T0CON1 Sets up  CLK Source (7:5)  Sync (4) & Prescale 3:0
;T0CON1 POR Val = b'00000000'
;Re-Use TMRPres as T0CON1 Temp register
;Keep T0CON1 7:4 and write bits 3:0 to  register
;Bits therefore will be cleared!
;TMRPres = (T0CON1 And 240 ) OR TMRPres
	movlw	240
	banksel	T0CON1
	andwf	T0CON1,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	iorwf	TMRPRES,F,BANKED
;Set the Source bit
;IF TMRSource <> OSC  THEN
	decf	TMRSOURCE,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ELSE477_1
;SET TMRPost.5 ON
	bsf	TMRPOST,5,BANKED
;ELSE
	bra	ENDIF477
ELSE477_1
;SET TMRPost.5 OFF
	bcf	TMRPOST,5,BANKED
;END IF
ENDIF477
;Write the TOCON register
;T0CON1 = TMRPres
	movff	TMRPRES,T0CON1
;Assumed for code below Timer0 is 16-bit capable
;Set Postscaler
;Re-Use TMRPost as T0CON0 Temp register
;Keep T0CON0 7:5  and write bits 5:0 to register
;Bits therefore will be cleared!
;TMRPost = (T0CON0 And 224) OR TMRPost
	movlw	224
	banksel	T0CON0
	andwf	T0CON0,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	iorwf	TMRPOST,F,BANKED
;Set TO16BIT
;Set TMRPost.4 OFF '8-bit Timer0
	bcf	TMRPOST,4,BANKED
;Write the TOCON register
;T0CON0 = TMRPost
	movff	TMRPOST,T0CON0
	banksel	0
	return

;********************************************************************************

;Source: usart.h (1284)
INITUSART
;Set the default value for USART handler - required when more than one USART
;comport = SCRIPT_DEFAULT_COMPORT
	movlw	1
	movwf	COMPORT,ACCESS
;PIC USART 1 Init
;U1BRGH=SPBRGH_TEMP
	banksel	U1BRGH
	clrf	U1BRGH,BANKED
;U1BRGL=SPBRGL_TEMP
	movlw	137
	movwf	U1BRGL,BANKED
;U1BRGS = BRGS1_SCRIPT
	bsf	U1CON0,U1BRGS,BANKED
;U1TXEN=1   'Enable TX1
	bsf	U1CON0,U1TXEN,BANKED
;U1RXEN=1   'Enable RX1
	bsf	U1CON0,U1RXEN,BANKED
;ON_U1CON1=1 'Enable USART1
	bsf	U1CON1,ON_U1CON1,BANKED
	banksel	0
	return

;********************************************************************************

;Source: millis.h (297)
INIT_MSCTR_INT
;Add the handler for the interrupt
;On Interrupt Timer0Overflow Call MsCtr_Int_Hdlr
	bsf	PIE3,TMR0IE,ACCESS
;MsCtr_ = 0
	banksel	MSCTR_
	clrf	MSCTR_,BANKED
	clrf	MSCTR__H,BANKED
	clrf	MSCTR__U,BANKED
	clrf	MSCTR__E,BANKED
;Millis = 0
	banksel	0
	rcall	FN_MILLIS
;16bit capable, but running in 8bit mode
;InitTimer0 Osc, PRE0_64 + TMR0_FOSC4 ,  POST0_1
	movlw	1
	banksel	TMRSOURCE
	movwf	TMRSOURCE,BANKED
	movlw	70
	movwf	TMRPRES,BANKED
	clrf	TMRPOST,BANKED
	banksel	0
	rcall	INITTIMER0399
;Call_SetTimer_Millis_macro
;SetTimer_Millis SCRIPT_TMR0INITVAL  + MILLIS_TIMER_VALUE_ADJUST   ' Reset Inital Counter value
;Macro Source: millis.h (576)
;Handle chips with TMR0H
;USe default 8-bit mode
;TMR0L = TMRValueMillis
	movlw	6
	banksel	TMR0L
	movwf	TMR0L,BANKED
;Call_StartTimer_Millis_macro
;StartTimer_Millis
;Macro Source: millis.h (616)
;Set T0EN on
	bsf	T0CON0,T0EN,BANKED
	banksel	0
	return

;********************************************************************************

INTERRUPT
;Use Automatic Context Save for K42 and K83 with MVECEN = OFF.  Interrupt priority not supported
;Store system variables
	movff	SysTemp1,SaveSysTemp1
	movff	SysTemp1_H,SaveSysTemp1_H
	movff	SysWordTempA,SaveSysWordTempA
	movff	SysWordTempA_H,SaveSysWordTempA_H
	movff	SysWordTempB,SaveSysWordTempB
	movff	SysWordTempB_H,SaveSysWordTempB_H
	movff	SysByteTempX,SaveSysByteTempX
	movff	FSR0L,SaveFSR0L
	movff	FSR0H,SaveFSR0H
;Select bank 0: the handlers expect BSR = 0
	movlb	0
;On Interrupt handlers
	btfss	PIE4,U1RXIE,ACCESS
	bra	NotU1RXIF
	btfss	PIR4,U1RXIF,ACCESS
	bra	NotU1RXIF
	call	SERRX_ISR
	bcf	PIR4,U1RXIF,ACCESS
	bra	INTERRUPTDONE
NotU1RXIF
	btfss	PIE3,TMR0IE,ACCESS
	bra	NotTMR0IF
	btfss	PIR3,TMR0IF,ACCESS
	bra	NotTMR0IF
	call	MSCTR_INT_HDLR
	bcf	PIR3,TMR0IF,ACCESS
	bra	INTERRUPTDONE
NotTMR0IF
;User Interrupt routine
INTERRUPTDONE
;Restore Context
;Restore system variables
	movff	SaveSysTemp1,SysTemp1
	movff	SaveSysTemp1_H,SysTemp1_H
	movff	SaveSysWordTempA,SysWordTempA
	movff	SaveSysWordTempA_H,SysWordTempA_H
	movff	SaveSysWordTempB,SysWordTempB
	movff	SaveSysWordTempB_H,SysWordTempB_H
	movff	SaveSysByteTempX,SysByteTempX
	movff	SaveFSR0L,FSR0L
	movff	SaveFSR0H,FSR0H
	retfie	1

;********************************************************************************

;Source: WIZ_Stack.h (1000)
IP_BUILDHEADERBROADCAST
;Record a broadcast to 255.255.255.255 (the chip builds the IPv4 header)
;WIZ_UdpDst1 = 255 : WIZ_UdpDst2 = 255 : WIZ_UdpDst3 = 255 : WIZ_UdpDst4 = 255
	banksel	WIZ_UDPDST1
	setf	WIZ_UDPDST1,BANKED
;WIZ_UdpDst1 = 255 : WIZ_UdpDst2 = 255 : WIZ_UdpDst3 = 255 : WIZ_UdpDst4 = 255
	setf	WIZ_UDPDST2,BANKED
;WIZ_UdpDst1 = 255 : WIZ_UdpDst2 = 255 : WIZ_UdpDst3 = 255 : WIZ_UdpDst4 = 255
	setf	WIZ_UDPDST3,BANKED
;WIZ_UdpDst1 = 255 : WIZ_UdpDst2 = 255 : WIZ_UdpDst3 = 255 : WIZ_UdpDst4 = 255
	setf	WIZ_UDPDST4,BANKED
;EthFrame(IP_PROTO) = IpBcProto
	movffl	IPBCPROTO,SYSETHFRAME_23
;IP_Length = IP_HEADER_LENGTH + IpBcLength
	movlw	20
	banksel	IPBCLENGTH
	addwf	IPBCLENGTH,W,BANKED
	movwf	IP_LENGTH,BANKED
	movlw	0
	addwfc	IPBCLENGTH_H,W,BANKED
	movwf	IP_LENGTH_H,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (993)
IP_BUILDHEADERTO
;Record where the datagram goes (the chip builds the IPv4 header)
;WIZ_UdpDst1 = IpTo1 : WIZ_UdpDst2 = IpTo2 : WIZ_UdpDst3 = IpTo3 : WIZ_UdpDst4 = IpTo4
	movff	IPTO1,WIZ_UDPDST1
;WIZ_UdpDst1 = IpTo1 : WIZ_UdpDst2 = IpTo2 : WIZ_UdpDst3 = IpTo3 : WIZ_UdpDst4 = IpTo4
	movff	IPTO2,WIZ_UDPDST2
;WIZ_UdpDst1 = IpTo1 : WIZ_UdpDst2 = IpTo2 : WIZ_UdpDst3 = IpTo3 : WIZ_UdpDst4 = IpTo4
	movff	IPTO3,WIZ_UDPDST3
;WIZ_UdpDst1 = IpTo1 : WIZ_UdpDst2 = IpTo2 : WIZ_UdpDst3 = IpTo3 : WIZ_UdpDst4 = IpTo4
	movff	IPTO4,WIZ_UDPDST4
;EthFrame(IP_PROTO) = IpToProto
	movffl	IPTOPROTO,SYSETHFRAME_23
;IP_Length = IP_HEADER_LENGTH + IpToLength
	movlw	20
	banksel	IPTOLENGTH
	addwf	IPTOLENGTH,W,BANKED
	movwf	IP_LENGTH,BANKED
	movlw	0
	addwfc	IPTOLENGTH_H,W,BANKED
	movwf	IP_LENGTH_H,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (988)
FN_IP_RESOLVENEXTHOP
;The chip resolves MAC addresses itself: always "found" (slot 0)
;IP_ResolveNextHop = 0
	banksel	IP_RESOLVENEXTHOP
	clrf	IP_RESOLVENEXTHOP,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (925)
IP_SETMASKGATEWAY
;The mask and gateway, kept in Net_ and written to the chip. Lease check: with an address set (a DHCP lease;
;NET_SetIP comes first), a mask or gateway that cannot be right - mask 0.0.0.0, gateway 0.x.x.x, or a gateway
;outside the board's own network - is replaced by the fixed IP_NETMASK and IP_GATEWAY, and Stack_LeaseFixed set
;(Stack_SetDnsServer then takes DNS_SERVER1-4 as well: the lease's other options are not trusted either). Seen on
;the W5200 board 20/11/2026: a lease with mask 0.0.0.0, gateway 0.0.0.0, DNS 129.80.1.244 - the local network
;worked, nothing through the router did (DNS, SNTP by name). DHCP clears the addresses with all zeros (no address
;set): that is not checked
;Net_Mask1 = SetMask1 : Net_Mask2 = SetMask2 : Net_Mask3 = SetMask3 : Net_Mask4 = SetMask4
	movff	SETMASK1,NET_MASK1
;Net_Mask1 = SetMask1 : Net_Mask2 = SetMask2 : Net_Mask3 = SetMask3 : Net_Mask4 = SetMask4
	movff	SETMASK2,NET_MASK2
;Net_Mask1 = SetMask1 : Net_Mask2 = SetMask2 : Net_Mask3 = SetMask3 : Net_Mask4 = SetMask4
	movff	SETMASK3,NET_MASK3
;Net_Mask1 = SetMask1 : Net_Mask2 = SetMask2 : Net_Mask3 = SetMask3 : Net_Mask4 = SetMask4
	movff	SETMASK4,NET_MASK4
;Net_Gateway1 = SetGw1 : Net_Gateway2 = SetGw2 : Net_Gateway3 = SetGw3 : Net_Gateway4 = SetGw4
	movff	SETGW1,NET_GATEWAY1
;Net_Gateway1 = SetGw1 : Net_Gateway2 = SetGw2 : Net_Gateway3 = SetGw3 : Net_Gateway4 = SetGw4
	movff	SETGW2,NET_GATEWAY2
;Net_Gateway1 = SetGw1 : Net_Gateway2 = SetGw2 : Net_Gateway3 = SetGw3 : Net_Gateway4 = SetGw4
	movff	SETGW3,NET_GATEWAY3
;Net_Gateway1 = SetGw1 : Net_Gateway2 = SetGw2 : Net_Gateway3 = SetGw3 : Net_Gateway4 = SetGw4
	movff	SETGW4,NET_GATEWAY4
;Stack_LeaseFixed = 0
	banksel	STACK_LEASEFIXED
	clrf	STACK_LEASEFIXED,BANKED
;If Net_IP1 <> 0 Then
	movf	NET_IP1,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF445
;If WIZ_MaskGatewayOk = 0 Then
	banksel	0
	call	FN_WIZ_MASKGATEWAYOK
	banksel	WIZ_MASKGATEWAYOK
	movf	WIZ_MASKGATEWAYOK,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF446
;Stack_LeaseFixed = 1
	movlw	1
	banksel	STACK_LEASEFIXED
	movwf	STACK_LEASEFIXED,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	setf	NET_MASK1,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	setf	NET_MASK2,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	setf	NET_MASK3,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	clrf	NET_MASK4,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	movlw	192
	movwf	NET_GATEWAY1,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	movlw	168
	movwf	NET_GATEWAY2,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	clrf	NET_GATEWAY3,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	movlw	250
	movwf	NET_GATEWAY4,BANKED
;CONSOLE_Print "Lease mask / gateway not usable - the fixed ones used" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable95
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable95
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable95
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*53
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Lease mask / gateway not usable - the fixed ones used" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End If
ENDIF446
;End If
ENDIF445
;WIZ_SetMask Net_Mask1, Net_Mask2, Net_Mask3, Net_Mask4
	movff	NET_MASK1,WIZMASK1
	movff	NET_MASK2,WIZMASK2
	movff	NET_MASK3,WIZMASK3
	movff	NET_MASK4,WIZMASK4
	banksel	0
	call	WIZ_SETMASK
;WIZ_SetGateway Net_Gateway1, Net_Gateway2, Net_Gateway3, Net_Gateway4
	movff	NET_GATEWAY1,WIZGW1
	movff	NET_GATEWAY2,WIZGW2
	movff	NET_GATEWAY3,WIZGW3
	movff	NET_GATEWAY4,WIZGW4
	goto	WIZ_SETGATEWAY

;********************************************************************************

;Source: WIZ_Stack.h (969)
IP_SETSTATIC
;The fixed address MY_IP, IP_NETMASK, IP_GATEWAY
;NET_SetIP MY_IP1, MY_IP2, MY_IP3, MY_IP4
	movlw	192
	banksel	SETIP1
	movwf	SETIP1,BANKED
	movlw	168
	movwf	SETIP2,BANKED
	clrf	SETIP3,BANKED
	movlw	121
	movwf	SETIP4,BANKED
	banksel	0
	call	NET_SETIP
;IP_SetMaskGateway IP_NETMASK1, IP_NETMASK2, IP_NETMASK3, IP_NETMASK4, IP_GATEWAY1, IP_GATEWAY2, IP_GATEWAY3, IP_GATEWAY4
	banksel	SETMASK1
	setf	SETMASK1,BANKED
	setf	SETMASK2,BANKED
	setf	SETMASK3,BANKED
	clrf	SETMASK4,BANKED
	movlw	192
	movwf	SETGW1,BANKED
	movlw	168
	movwf	SETGW2,BANKED
	clrf	SETGW3,BANKED
	movlw	250
	movwf	SETGW4,BANKED
	banksel	0
	bra	IP_SETMASKGATEWAY

;********************************************************************************

;Source: string.h (88)
FN_LEN
;Len = LENTemp(0)
	movff	SysLENTEMPHandler,AFSR0
	movff	SysLENTEMPHandler_H,AFSR0_H
	movff	INDF0,LEN
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (463)
LOOKUP
;Resolve a name and report the address, or why there is none
;CONSOLE_Print LookUpName : CONSOLE_Print " "
	movff	SysLOOKUPNAMEHandler,SysCONTEXTHandler
	movff	SysLOOKUPNAMEHandler_H,SysCONTEXTHandler_H
	call	CONSOLE_PRINT
;CONSOLE_Print LookUpName : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;DNS_Resolve LookUpName, DNS_IP1, DNS_IP2, DNS_IP3, DNS_IP4, DNS_Status
	movff	SysLOOKUPNAMEHandler,SysDNSNAMEHandler
	movff	SysLOOKUPNAMEHandler_H,SysDNSNAMEHandler_H
	movlw	208
	banksel	DNSWAITMS
	movwf	DNSWAITMS,BANKED
	movlw	7
	movwf	DNSWAITMS_H,BANKED
	banksel	0
	call	DNS_RESOLVE
	movff	DNSIP1,DNS_IP1
	movff	DNSIP2,DNS_IP2
	movff	DNSIP3,DNS_IP3
	movff	DNSIP4,DNS_IP4
	movff	DNSSTATUS,DNS_STATUS
;If DNS_Status = DNS_RESULT_OK Then
	banksel	DNS_STATUS
	movf	DNS_STATUS,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE24_1
;PrintIP DNS_IP1, DNS_IP2, DNS_IP3, DNS_IP4
	movff	DNS_IP1,PRIP1
	movff	DNS_IP2,PRIP2
	movff	DNS_IP3,PRIP3
	movff	DNS_IP4,PRIP4
	banksel	0
	call	PRINTIP
;Else
	bra	ENDIF24
ELSE24_1
;CONSOLE_Print "failed "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable57
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable57
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable57
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Number DNS_Status
	movff	DNS_STATUS,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;End If
ENDIF24
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Source: millis.h (566)
FN_MILLIS
;dim Millis, MsCtr_ as long
;disable interrupts while we read millis or we might get an
;inconsistent value (e.g. in the middle of a write to millis)
;IntOff
	banksel	SYSINTSTATESAVE0
	bcf	SYSINTSTATESAVE0,0,BANKED
	btfsc	INTCON0,GIE,ACCESS
	bsf	SYSINTSTATESAVE0,0,BANKED
	bcf	INTCON0,GIE,ACCESS
;Millis = MsCtr_
	movff	MSCTR_,MILLIS
	movff	MSCTR__H,MILLIS_H
	movff	MSCTR__U,MILLIS_U
	movff	MSCTR__E,MILLIS_E
;IntOn
	btfss	SYSINTSTATESAVE0,0,BANKED
	bcf	INTCON0,GIE,ACCESS
	btfsc	SYSINTSTATESAVE0,0,BANKED
	bsf	INTCON0,GIE,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (289)
MQTT_BEGIN
;Start a message: its type, and a place for the remaining length (filled in by MQTT_Send)
;MQTT_TxLength = 0
	banksel	MQTT_TXLENGTH
	clrf	MQTT_TXLENGTH,BANKED
;MQTT_TxExtra = 0
	clrf	MQTT_TXEXTRA,BANKED
	clrf	MQTT_TXEXTRA_H,BANKED
;MQTT_Put MqttType
	movff	MQTTTYPE,MQTTBYTE
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 0
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	bra	MQTT_PUT

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (726)
MQTT_BUILDVALUES
;The payload for enc28j60/values: the first five values of /v (PageValues.h), each 0 replaced by a value, then }.
;Not all twelve: the message must fit MQTT_TX_SIZE (100 bytes) - with the time values it was cut short
;Dim JsonIndex, JsonLength As Word
;Dim JsonByte, JsonValueNo As Byte
;TakeValues
	call	TAKEVALUES
;ReadTable PageValues, 0, JsonLength
	movlw	73
	banksel	JSONLENGTH
	movwf	JSONLENGTH,BANKED
	clrf	JSONLENGTH_H,BANKED
;JsonValueNo = 0
	clrf	JSONVALUENO,BANKED
;For JsonIndex = 1 To JsonLength
;Legacy method
	clrf	JSONINDEX,BANKED
	clrf	JSONINDEX_H,BANKED
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	movff	JSONLENGTH,SysWORDTempA
	movff	JSONLENGTH_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd34
SysForLoop34
	banksel	JSONINDEX
	incf	JSONINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	JSONINDEX_H,F,BANKED
;ReadTable PageValues, JsonIndex, JsonByte
	movff	JSONINDEX,SYSSTRINGA
	banksel	0
	call	PAGEVALUES
	banksel	JSONBYTE
	movwf	JSONBYTE,BANKED
;If JsonByte = 0 Then
	movf	JSONBYTE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE422_1
;JsonValueNo++
	incf	JSONVALUENO,F,BANKED
;MQTT_PutValue PageValue(JsonValueNo)
	lfsr	0,PAGEVALUE
	movf	JSONVALUENO,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,MQTTVALUE
	banksel	0
	rcall	MQTT_PUTVALUE
;If JsonValueNo = 5 Then
	movlw	5
	banksel	JSONVALUENO
	subwf	JSONVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF424
;MQTT_Put 125
	movlw	125
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;Exit Sub
	return
;End If
ENDIF424
;Else
	bra	ENDIF422
ELSE422_1
;MQTT_Put JsonByte
	movff	JSONBYTE,MQTTBYTE
	banksel	0
	rcall	MQTT_PUT
;End If
ENDIF422
;Next
	movff	JSONINDEX,SysWORDTempA
	movff	JSONINDEX_H,SysWORDTempA_H
	movff	JSONLENGTH,SysWORDTempB
	movff	JSONLENGTH_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop34
SysForLoopEnd34
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (765)
MQTT_COMMAND
;enc28j60/led/<CommandPin>: set, clear or toggle PORTD pin 0 to 7 (made an output), as the web Toggle buttons do
;Dim CommandMask As Byte
;If CommandPin < 48 Then Exit Sub
	movlw	48
	subwf	COMMANDPIN,W,ACCESS
	btfss	STATUS, C,ACCESS
;If CommandPin < 48 Then Exit Sub
	return
;If CommandPin < 48 Then Exit Sub
;If CommandPin > 55 Then Exit Sub
	movf	COMMANDPIN,W,ACCESS
	sublw	55
	btfss	STATUS, C,ACCESS
;If CommandPin > 55 Then Exit Sub
	return
;If CommandPin > 55 Then Exit Sub
;CommandMask = FnLSL(1, CommandPin - 48)
	movlw	1
	movwf	SYSBYTETEMPB,ACCESS
	movlw	48
	subwf	COMMANDPIN,W,ACCESS
	banksel	NUMBITS
	movwf	NUMBITS,BANKED
	banksel	0
	call	FN_FNLSL292
	movff	SYSFNLSLBYTE,COMMANDMASK
;TRISD = TRISD And (CommandMask Xor 255)
	movlw	255
	xorwf	COMMANDMASK,W,ACCESS
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movf	TRISD,W,ACCESS
	andwf	SysTemp3,W,BANKED
	movwf	TRISD,ACCESS
;If CommandSet = MQTT_SET_ON Then LATD = LATD Or CommandMask
	decf	COMMANDSET,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF428
;If CommandSet = MQTT_SET_ON Then LATD = LATD Or CommandMask
	movf	LATD,W,ACCESS
	iorwf	COMMANDMASK,W,ACCESS
	movwf	LATD,ACCESS
;If CommandSet = MQTT_SET_ON Then LATD = LATD Or CommandMask
ENDIF428
;If CommandSet = MQTT_SET_OFF Then LATD = LATD And (CommandMask Xor 255)
	movf	COMMANDSET,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF429
;If CommandSet = MQTT_SET_OFF Then LATD = LATD And (CommandMask Xor 255)
	movlw	255
	xorwf	COMMANDMASK,W,ACCESS
	movwf	SysTemp3,BANKED
	movf	LATD,W,ACCESS
	andwf	SysTemp3,W,BANKED
	movwf	LATD,ACCESS
;If CommandSet = MQTT_SET_OFF Then LATD = LATD And (CommandMask Xor 255)
ENDIF429
;If CommandSet = MQTT_SET_TOGGLE Then LATD = LATD Xor CommandMask
	movlw	2
	subwf	COMMANDSET,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF430
;If CommandSet = MQTT_SET_TOGGLE Then LATD = LATD Xor CommandMask
	movf	LATD,W,ACCESS
	xorwf	COMMANDMASK,W,ACCESS
	movwf	LATD,ACCESS
;If CommandSet = MQTT_SET_TOGGLE Then LATD = LATD Xor CommandMask
ENDIF430
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (754)
FN_MQTT_DISCOVERYBYTE
;Byte DiscoveryIndex (from 1) of the discovery payload
;Dim DiscoveryValue As Byte
;If DiscoveryIndex <= HADiscovery_Size1 Then
	movff	DISCOVERYINDEX,SysWORDTempB
	movff	DISCOVERYINDEX_H,SysWORDTempB_H
	movlw	140
	movwf	SysWORDTempA,ACCESS
	movlw	7
	movwf	SysWORDTempA_H,ACCESS
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE425_1
;ReadTable HADiscovery1, DiscoveryIndex, DiscoveryValue
	movff	DISCOVERYINDEX,SYSSTRINGA
	movff	DISCOVERYINDEX_H,SYSSTRINGA_H
	call	HADISCOVERY1
	banksel	DISCOVERYVALUE
	movwf	DISCOVERYVALUE,BANKED
;Else
	bra	ENDIF425
ELSE425_1
;ReadTable HADiscovery2, DiscoveryIndex - HADiscovery_Size1, DiscoveryValue
	movlw	140
	banksel	DISCOVERYINDEX
	subwf	DISCOVERYINDEX,W,BANKED
	movwf	SYSSTRINGA,ACCESS
	movlw	7
	subwfb	DISCOVERYINDEX_H,W,BANKED
	movwf	SYSSTRINGA_H,ACCESS
	banksel	0
	call	HADISCOVERY2
	banksel	DISCOVERYVALUE
	movwf	DISCOVERYVALUE,BANKED
;End If
ENDIF425
;MQTT_DiscoveryByte = DiscoveryValue
	movff	DISCOVERYVALUE,MQTT_DISCOVERYBYTE
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (749)
FN_MQTT_DISCOVERYLENGTH
;The discovery payload: HADiscovery.json without its line ends (two tables: the 18F file also has the PORTB inputs)
;MQTT_DiscoveryLength = HADiscovery_Size1 + HADiscovery_Size2
	movlw	130
	banksel	MQTT_DISCOVERYLENGTH
	movwf	MQTT_DISCOVERYLENGTH,BANKED
	movlw	11
	movwf	MQTT_DISCOVERYLENGTH_H,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (337)
MQTT_FILLDATA
;TCP asks for MqttCount bytes of the message from byte MqttOffset (0 = first): the first MQTT_TxLength come from
;MQTT_Tx, the rest (discovery payload) from the program
;Dim MqttPos, MqttIndex As Word
;MqttPos = TCP_DATA
	movlw	54
	banksel	MQTTPOS
	movwf	MQTTPOS,BANKED
	clrf	MQTTPOS_H,BANKED
;For MqttIndex = MqttOffset + 1 To MqttOffset + MqttCount
;Legacy method
	movlw	1
	addwf	MQTTOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	MQTTOFFSET_H
	addwfc	MQTTOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	subwf	SysTemp2,W,BANKED
	banksel	MQTTINDEX
	movwf	MQTTINDEX,BANKED
	movlw	0
	banksel	SYSTEMP2_H
	subwfb	SysTemp2_H,W,BANKED
	banksel	MQTTINDEX_H
	movwf	MQTTINDEX_H,BANKED
	movlw	1
	addwf	MQTTOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	MQTTOFFSET_H
	addwfc	MQTTOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	banksel	MQTTCOUNT
	movf	MQTTCOUNT,W,BANKED
	addwf	MQTTOFFSET,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	MQTTCOUNT_H
	movf	MQTTCOUNT_H,W,BANKED
	addwfc	MQTTOFFSET_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movff	SysTemp2,SysWORDTempB
	movff	SysTemp2_H,SysWORDTempB_H
	movff	SysTemp1,SysWORDTempA
	movff	SysTemp1_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoopEnd20
SysForLoop20
	banksel	MQTTINDEX
	incf	MQTTINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	MQTTINDEX_H,F,BANKED
;If MqttIndex <= MQTT_TxLength Then
	movff	MQTTINDEX,SysWORDTempB
	movff	MQTTINDEX_H,SysWORDTempB_H
	movff	MQTT_TXLENGTH,SysWORDTempA
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE220_1
;EthFrame(MqttPos) = MQTT_Tx(MqttIndex)
	lfsr	0,MQTT_TX
	banksel	MQTTINDEX
	movf	MQTTINDEX,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTINDEX_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp2
	movff	SysArrayTemp2,SysArrayTemp1
	lfsr	0,ETHFRAME
	movf	MQTTPOS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTPOS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
;Else
	bra	ENDIF220
ELSE220_1
;EthFrame(MqttPos) = MQTT_DiscoveryByte(MqttIndex - MQTT_TxLength)
	banksel	MQTT_TXLENGTH
	movf	MQTT_TXLENGTH,W,BANKED
	subwf	MQTTINDEX,W,BANKED
	banksel	DISCOVERYINDEX
	movwf	DISCOVERYINDEX,BANKED
	movlw	0
	banksel	MQTTINDEX_H
	subwfb	MQTTINDEX_H,W,BANKED
	banksel	DISCOVERYINDEX_H
	movwf	DISCOVERYINDEX_H,BANKED
	banksel	0
	rcall	FN_MQTT_DISCOVERYBYTE
	lfsr	0,ETHFRAME
	banksel	MQTTPOS
	movf	MQTTPOS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTPOS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	MQTT_DISCOVERYBYTE,INDF0
;End If
ENDIF220
;MqttPos++
	incf	MQTTPOS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	MQTTPOS_H,F,BANKED
;Next
	movf	MQTTCOUNT,W,BANKED
	addwf	MQTTOFFSET,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTCOUNT_H
	movf	MQTTCOUNT_H,W,BANKED
	addwfc	MQTTOFFSET_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movff	MQTTINDEX,SysWORDTempA
	movff	MQTTINDEX_H,SysWORDTempA_H
	movff	SysTemp2,SysWORDTempB
	movff	SysTemp2_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop20
SysForLoopEnd20
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (356)
MQTT_HANDLEDATA
;TCP_RxLength bytes from the broker in EthFrame from TCP_RxData: one or more packets
;Dim MqttPos, MqttStop, MqttNext As Word
;Dim MqttType, MqttLength As Byte
;MqttPos = TCP_RxData
	movff	TCP_RXDATA,MQTTPOS
	movff	TCP_RXDATA_H,MQTTPOS_H
;MqttStop = TCP_RxData + TCP_RxLength
	banksel	TCP_RXLENGTH
	movf	TCP_RXLENGTH,W,BANKED
	addwf	TCP_RXDATA,W,BANKED
	banksel	MQTTSTOP
	movwf	MQTTSTOP,BANKED
	banksel	TCP_RXLENGTH_H
	movf	TCP_RXLENGTH_H,W,BANKED
	addwfc	TCP_RXDATA_H,W,BANKED
	banksel	MQTTSTOP_H
	movwf	MQTTSTOP_H,BANKED
;Do While MqttPos + 1 < MqttStop
SysDoLoop_S10
	movlw	1
	banksel	MQTTPOS
	addwf	mqttpos,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	MQTTPOS_H
	addwfc	mqttpos_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempA
	movff	SysTemp2_H,SysWORDTempA_H
	movff	mqttstop,SysWORDTempB
	movff	mqttstop_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E10
;MqttType = EthFrame(MqttPos) And 0xF0
	lfsr	0,ETHFRAME
	banksel	MQTTPOS
	movf	MQTTPOS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTPOS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movlw	240
	andwf	INDF0,W,ACCESS
	movwf	MQTTTYPE,BANKED
;MqttLength = EthFrame(MqttPos + 1)
	lfsr	0,ETHFRAME
	movf	MQTTPOS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPOS_H
	movf	MQTTPOS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,MQTTLENGTH
;A remaining length of 128 or more takes more bytes: not expected from this broker, so stop reading
;If MqttLength > 127 Then Exit Sub
	banksel	MQTTLENGTH
	movf	MQTTLENGTH,W,BANKED
	sublw	127
	btfsc	STATUS, C,ACCESS
	bra	ENDIF222
;If MqttLength > 127 Then Exit Sub
	banksel	0
	return
;If MqttLength > 127 Then Exit Sub
ENDIF222
;MqttNext = MqttPos + 2 + MqttLength
	movlw	2
	addwf	MQTTPOS,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	MQTTPOS_H
	addwfc	MQTTPOS_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	banksel	MQTTLENGTH
	movf	MQTTLENGTH,W,BANKED
	banksel	SYSTEMP2
	addwf	SysTemp2,W,BANKED
	banksel	MQTTNEXT
	movwf	MQTTNEXT,BANKED
	movlw	0
	banksel	SYSTEMP2_H
	addwfc	SysTemp2_H,W,BANKED
	banksel	MQTTNEXT_H
	movwf	MQTTNEXT_H,BANKED
;If MqttNext > MqttStop Then Exit Sub
	movff	MQTTNEXT,SysWORDTempB
	movff	MQTTNEXT_H,SysWORDTempB_H
	movff	MQTTSTOP,SysWORDTempA
	movff	MQTTSTOP_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
;If MqttNext > MqttStop Then Exit Sub
	return
;If MqttNext > MqttStop Then Exit Sub
;Select Case MqttType
;Case MQTT_CONNACK
SysSelect2Case1
	movlw	32
	banksel	MQTTTYPE
	subwf	MQTTTYPE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect2Case2
;Byte 4 is the return code: 0 = accepted
;If EthFrame(MqttPos + 3) = 0 Then
	lfsr	0,ETHFRAME
	movf	MQTTPOS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPOS_H
	movf	MQTTPOS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movf	INDF0,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ELSE224_1
;MQTT_SendSubscribe
	banksel	0
	rcall	MQTT_SENDSUBSCRIBE
;MQTT_State = MQTT_SUBSCRIBING
	movlw	3
	banksel	MQTT_STATE
	movwf	MQTT_STATE,BANKED
;MQTT_WaitLeft = MQTT_RETRY_S
	movlw	10
	movwf	MQTT_WAITLEFT,BANKED
;Else
	bra	ENDIF224
ELSE224_1
;CONSOLE_Print "MQTT refused " : CONSOLE_Number EthFrame(MqttPos + 3) : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable136
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable136
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable136
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*13
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "MQTT refused " : CONSOLE_Number EthFrame(MqttPos + 3) : CONSOLE_CRLF
	lfsr	0,ETHFRAME
	banksel	MQTTPOS
	movf	MQTTPOS,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPOS_H
	movf	MQTTPOS_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	banksel	0
	call	CONSOLE_NUMBER
;CONSOLE_Print "MQTT refused " : CONSOLE_Number EthFrame(MqttPos + 3) : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;TCP_ClientClose
	call	TCP_CLIENTCLOSE
;End If
ENDIF224
;Case MQTT_SUBACK
	bra	SysSelectEnd2
SysSelect2Case2
	movlw	144
	subwf	MQTTTYPE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect2Case3
;MQTT_State = MQTT_READY
	movlw	4
	movwf	MQTT_STATE,BANKED
;MQTT_PublishLeft = 1
	movlw	1
	movwf	MQTT_PUBLISHLEFT,BANKED
;MQTT_AnnouncePending = 1
	movlw	1
	movwf	MQTT_ANNOUNCEPENDING,BANKED
;MQTT_OnlinePending = 1
	movlw	1
	movwf	MQTT_ONLINEPENDING,BANKED
;CONSOLE_Print "MQTT ready" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable137
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable137
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable137
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "MQTT ready" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Case MQTT_PUBLISH
	bra	SysSelectEnd2
SysSelect2Case3
	movlw	48
	subwf	MQTTTYPE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelectEnd2
;MQTT_ReceivePublish MqttPos, MqttNext
	movff	MQTTPOS,MQTTPUBSTART
	movff	MQTTPOS_H,MQTTPUBSTART_H
	movff	MQTTNEXT,MQTTPUBSTOP
	movff	MQTTNEXT_H,MQTTPUBSTOP_H
	banksel	0
	rcall	MQTT_RECEIVEPUBLISH
;End Select
SysSelectEnd2
;MqttPos = MqttNext
	movff	MQTTNEXT,MQTTPOS
	movff	MQTTNEXT_H,MQTTPOS_H
;Loop
	bra	SysDoLoop_S10
SysDoLoop_E10
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (125)
MQTT_INIT
;RAM is not cleared at reset. First connection attempt at the first tick
;MQTT_State = MQTT_OFFLINE
	banksel	MQTT_STATE
	clrf	MQTT_STATE,BANKED
;MQTT_RetryLeft = 1
	movlw	1
	movwf	MQTT_RETRYLEFT,BANKED
;MQTT_WaitLeft = 0
	clrf	MQTT_WAITLEFT,BANKED
;MQTT_PublishLeft = MQTT_PUBLISH_S
	movlw	5
	movwf	MQTT_PUBLISHLEFT,BANKED
;MQTT_QuietSeconds = 0
	clrf	MQTT_QUIETSECONDS,BANKED
;MQTT_TxLength = 0
	clrf	MQTT_TXLENGTH,BANKED
;MQTT_TxExtra = 0
	clrf	MQTT_TXEXTRA,BANKED
	clrf	MQTT_TXEXTRA_H,BANKED
;MQTT_AnnouncePending = 0
	clrf	MQTT_ANNOUNCEPENDING,BANKED
;MQTT_OnlinePending = 0
	clrf	MQTT_ONLINEPENDING,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (297)
MQTT_PUT
;One byte of the message; bytes beyond MQTT_TX_SIZE are dropped
;If MQTT_TxLength < MQTT_TX_SIZE Then
	movlw	100
	banksel	MQTT_TXLENGTH
	subwf	MQTT_TXLENGTH,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF216
;MQTT_TxLength++
	incf	MQTT_TXLENGTH,F,BANKED
;MQTT_Tx(MQTT_TxLength) = MqttByte
	lfsr	0,MQTT_TX
	movf	MQTT_TXLENGTH,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	MQTTBYTE,INDF0
;End If
ENDIF216
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (305)
MQTT_PUTSTRING
;An MQTT string: 2-byte length, then the characters
;Dim MqttTextIndex As Byte
;MQTT_Put 0
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put Len(MqttText)
	movff	SysMQTTTEXTHandler,SysLENTEMPHandler
	movff	SysMQTTTEXTHandler_H,SysLENTEMPHandler_H
	rcall	FN_LEN
	movff	LEN,MQTTBYTE
	rcall	MQTT_PUT
;For MqttTextIndex = 1 To Len(MqttText)
	movff	SysMQTTTEXTHandler,SysLENTEMPHandler
	movff	SysMQTTTEXTHandler_H,SysLENTEMPHandler_H
	rcall	FN_LEN
;Legacy method
	banksel	MQTTTEXTINDEX
	clrf	MQTTTEXTINDEX,BANKED
	movlw	1
	banksel	LEN
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd19
SysForLoop19
	banksel	MQTTTEXTINDEX
	incf	MQTTTEXTINDEX,F,BANKED
;MQTT_Put MqttText(MqttTextIndex)
	movf	MQTTTEXTINDEX,W,BANKED
	banksel	SYSMQTTTEXTHANDLER
	addwf	SysMQTTTEXTHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysMQTTTEXTHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,MQTTBYTE
	banksel	0
	rcall	MQTT_PUT
;Next
	banksel	LEN
	movf	LEN,W,BANKED
	banksel	MQTTTEXTINDEX
	subwf	MQTTTEXTINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop19
SysForLoopEnd19
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (315)
MQTT_PUTVALUE
;A value as three characters, space-padded ("170", " 85", "  5"), as on the web pages
;If MqttValue >= 100 Then
	movlw	100
	banksel	MQTTVALUE
	subwf	MQTTVALUE,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ELSE469_1
;MQTT_Put 48 + MqttValue / 100
	movff	MQTTVALUE,SysBYTETempA
	movlw	100
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSDIVSUB
	movlw	48
	addwf	SysBYTETempA,W,ACCESS
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;Else
	bra	ENDIF469
ELSE469_1
;MQTT_Put 32
	movlw	32
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;End If
ENDIF469
;If MqttValue >= 10 Then
	movlw	10
	banksel	MQTTVALUE
	subwf	MQTTVALUE,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ELSE470_1
;MQTT_Put 48 + (MqttValue / 10) % 10
	movff	MQTTVALUE,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSDIVSUB
	movff	SysBYTETempA,SysTemp3
	movff	SysTemp3,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	call	SYSDIVSUB
	movlw	48
	addwf	SysBYTETempX,W,ACCESS
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;Else
	bra	ENDIF470
ELSE470_1
;MQTT_Put 32
	movlw	32
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;End If
ENDIF470
;MQTT_Put 48 + MqttValue % 10
	movff	MQTTVALUE,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	call	SYSDIVSUB
	movlw	48
	addwf	SysBYTETempX,W,ACCESS
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	bra	MQTT_PUT

;********************************************************************************

;Source: ENC28J60_MQTT.h (401)
MQTT_RECEIVEPUBLISH
;A PUBLISH (QoS 0) from MqttPubStart to MqttPubStop: 2-byte topic length, topic, payload. A topic of
;MQTT_COMMAND_PREFIX and one more character is a command
;Dim MqttTopicLength, MqttTopic, MqttPayload, MqttIndex As Word
;Dim MqttPrefix As String * 20
;Dim MqttCmdChar, MqttSetting As Byte
;MqttPrefix = MQTT_COMMAND_PREFIX
	lfsr	1,MQTTPREFIX
	movlw	low StringTable80
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable80
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable80
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
;MqttTopicLength = EthFrame(MqttPubStart + 3)
	lfsr	0,ETHFRAME
	banksel	MQTTPUBSTART
	movf	MQTTPUBSTART,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPUBSTART_H
	movf	MQTTPUBSTART_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,MQTTTOPICLENGTH
	banksel	MQTTTOPICLENGTH_H
	clrf	MQTTTOPICLENGTH_H,BANKED
;MqttTopic = MqttPubStart + 4
	movlw	4
	addwf	MQTTPUBSTART,W,BANKED
	movwf	MQTTTOPIC,BANKED
	movlw	0
	addwfc	MQTTPUBSTART_H,W,BANKED
	movwf	MQTTTOPIC_H,BANKED
;MqttPayload = MqttTopic + MqttTopicLength
	movf	MQTTTOPICLENGTH,W,BANKED
	addwf	MQTTTOPIC,W,BANKED
	movwf	MQTTPAYLOAD,BANKED
	movf	MQTTTOPICLENGTH_H,W,BANKED
	addwfc	MQTTTOPIC_H,W,BANKED
	movwf	MQTTPAYLOAD_H,BANKED
;If MqttPayload > MqttPubStop Then Exit Sub
	movff	MQTTPAYLOAD,SysWORDTempB
	movff	MQTTPAYLOAD_H,SysWORDTempB_H
	movff	MQTTPUBSTOP,SysWORDTempA
	movff	MQTTPUBSTOP_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
;If MqttPayload > MqttPubStop Then Exit Sub
	return
;If MqttPayload > MqttPubStop Then Exit Sub
;If MqttTopicLength <> Len(MqttPrefix) + 1 Then Exit Sub
	movlw	low MQTTPREFIX
	banksel	SYSLENTEMPHANDLER
	movwf	SysLENTEMPHandler,BANKED
	movlw	high MQTTPREFIX
	movwf	SysLENTEMPHandler_H,BANKED
	banksel	0
	rcall	FN_LEN
	banksel	LEN
	incf	LEN,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	MQTTTOPICLENGTH,SysWORDTempA
	movff	MQTTTOPICLENGTH_H,SysWORDTempA_H
	movff	SysTemp3,SysWORDTempB
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If MqttTopicLength <> Len(MqttPrefix) + 1 Then Exit Sub
	return
;If MqttTopicLength <> Len(MqttPrefix) + 1 Then Exit Sub
;For MqttIndex = 1 To Len(MqttPrefix)
	movlw	low MQTTPREFIX
	banksel	SYSLENTEMPHANDLER
	movwf	SysLENTEMPHandler,BANKED
	movlw	high MQTTPREFIX
	movwf	SysLENTEMPHandler_H,BANKED
	banksel	0
	rcall	FN_LEN
;Legacy method
	banksel	MQTTINDEX
	clrf	MQTTINDEX,BANKED
	clrf	MQTTINDEX_H,BANKED
	movlw	1
	banksel	LEN
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd21
SysForLoop21
	banksel	MQTTINDEX
	incf	MQTTINDEX,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	MQTTINDEX_H,F,BANKED
;If EthFrame(MqttTopic + MqttIndex - 1) <> MqttPrefix(MqttIndex) Then Exit Sub
	lfsr	0,MQTTPREFIX
	movf	MQTTINDEX,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTINDEX_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movf	MQTTTOPIC,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTTOPIC_H
	movf	MQTTTOPIC_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	banksel	MQTTINDEX
	movf	MQTTINDEX,W,BANKED
	banksel	SYSTEMP2
	addwf	SysTemp2,W,BANKED
	movwf	SysTemp1,BANKED
	banksel	MQTTINDEX_H
	movf	MQTTINDEX_H,W,BANKED
	banksel	SYSTEMP2_H
	addwfc	SysTemp2_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	movlw	1
	subwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	subwfb	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	movf	SYSARRAYTEMP1,W,BANKED
	subwf	SYSARRAYTEMP2,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF228
;If EthFrame(MqttTopic + MqttIndex - 1) <> MqttPrefix(MqttIndex) Then Exit Sub
	banksel	0
	return
;If EthFrame(MqttTopic + MqttIndex - 1) <> MqttPrefix(MqttIndex) Then Exit Sub
ENDIF228
;Next
	movff	MQTTINDEX,SysWORDTempA
	movff	MQTTINDEX_H,SysWORDTempA_H
	movff	LEN,SysWORDTempB
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop21
SysForLoopEnd21
;MqttCmdChar = EthFrame(MqttPayload - 1)
	lfsr	0,ETHFRAME
	banksel	MQTTPAYLOAD
	movf	MQTTPAYLOAD,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPAYLOAD_H
	movf	MQTTPAYLOAD_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	subwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	subwfb	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,MQTTCMDCHAR
;Payload: "ON" or "1" on, "OFF" or "0" off, anything else toggles
;MqttSetting = MQTT_SET_TOGGLE
	movlw	2
	banksel	MQTTSETTING
	movwf	MQTTSETTING,BANKED
;If MqttPayload < MqttPubStop Then
	movff	MQTTPAYLOAD,SysWORDTempA
	movff	MQTTPAYLOAD_H,SysWORDTempA_H
	movff	MQTTPUBSTOP,SysWORDTempB
	movff	MQTTPUBSTOP_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF230
;If EthFrame(MqttPayload) = 49 Then MqttSetting = MQTT_SET_ON
	lfsr	0,ETHFRAME
	banksel	MQTTPAYLOAD
	movf	MQTTPAYLOAD,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTPAYLOAD_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movlw	49
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF231
;If EthFrame(MqttPayload) = 49 Then MqttSetting = MQTT_SET_ON
	movlw	1
	movwf	MQTTSETTING,BANKED
;If EthFrame(MqttPayload) = 49 Then MqttSetting = MQTT_SET_ON
ENDIF231
;If EthFrame(MqttPayload) = 48 Then MqttSetting = MQTT_SET_OFF
	lfsr	0,ETHFRAME
	movf	MQTTPAYLOAD,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTPAYLOAD_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movlw	48
	subwf	INDF0,W,ACCESS
	btfsc	STATUS, Z,ACCESS
;If EthFrame(MqttPayload) = 48 Then MqttSetting = MQTT_SET_OFF
	clrf	MQTTSETTING,BANKED
;If EthFrame(MqttPayload) = 48 Then MqttSetting = MQTT_SET_OFF
;If MqttPayload + 1 < MqttPubStop Then
	movlw	1
	addwf	MQTTPAYLOAD,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	banksel	MQTTPAYLOAD_H
	addwfc	MQTTPAYLOAD_H,W,BANKED
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempA
	movff	SysTemp2_H,SysWORDTempA_H
	movff	MQTTPUBSTOP,SysWORDTempB
	movff	MQTTPUBSTOP_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF233
;If EthFrame(MqttPayload) = 79 Then
	lfsr	0,ETHFRAME
	banksel	MQTTPAYLOAD
	movf	MQTTPAYLOAD,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	MQTTPAYLOAD_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movlw	79
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF234
;If EthFrame(MqttPayload + 1) = 78 Then MqttSetting = MQTT_SET_ON
	lfsr	0,ETHFRAME
	movf	MQTTPAYLOAD,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPAYLOAD_H
	movf	MQTTPAYLOAD_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	78
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF235
;If EthFrame(MqttPayload + 1) = 78 Then MqttSetting = MQTT_SET_ON
	movlw	1
	banksel	MQTTSETTING
	movwf	MQTTSETTING,BANKED
;If EthFrame(MqttPayload + 1) = 78 Then MqttSetting = MQTT_SET_ON
ENDIF235
;If EthFrame(MqttPayload + 1) = 70 Then MqttSetting = MQTT_SET_OFF
	lfsr	0,ETHFRAME
	banksel	MQTTPAYLOAD
	movf	MQTTPAYLOAD,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	banksel	MQTTPAYLOAD_H
	movf	MQTTPAYLOAD_H,W,BANKED
	addwfc	AFSR0_H,W,ACCESS
	banksel	SYSTEMP2_H
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	70
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF236
;If EthFrame(MqttPayload + 1) = 70 Then MqttSetting = MQTT_SET_OFF
	banksel	MQTTSETTING
	clrf	MQTTSETTING,BANKED
;If EthFrame(MqttPayload + 1) = 70 Then MqttSetting = MQTT_SET_OFF
ENDIF236
;End If
ENDIF234
;End If
ENDIF233
;End If
ENDIF230
;MQTT_Command MqttCmdChar, MqttSetting
	movff	MQTTCMDCHAR,COMMANDPIN
	movff	MQTTSETTING,COMMANDSET
	banksel	0
	rcall	MQTT_COMMAND
;Report the new state at the next tick (within 1 s), not at the next MQTT_PUBLISH_S
;MQTT_PublishLeft = 1
	movlw	1
	banksel	MQTT_PUBLISHLEFT
	movwf	MQTT_PUBLISHLEFT,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (330)
MQTT_SEND
;Fill in the remaining length (all bytes after the first two) and hand the message to TCP
;MQTT_Tx(2) = MQTT_TxLength - 2
	movlw	2
	banksel	MQTT_TXLENGTH
	subwf	MQTT_TXLENGTH,W,BANKED
	banksel	SYSMQTT_TX_2
	movwf	SYSMQTT_TX_2,BANKED
;TCP_ClientSend MQTT_TxLength
	movff	MQTT_TXLENGTH,TCPCLIENTLENGTH
	banksel	TCPCLIENTLENGTH_H
	clrf	TCPCLIENTLENGTH_H,BANKED
	banksel	0
	call	TCP_CLIENTSEND
;MQTT_QuietSeconds = 0
	banksel	MQTT_QUIETSECONDS
	clrf	MQTT_QUIETSECONDS,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (213)
MQTT_SENDCONNECT
;CONNECT: protocol "MQTT" level 4; flags 0xE6 = user name, password, will retain, will (QoS 0), clean session;
;keep-alive; then client id, will topic, will message ("offline"), user, password
;MQTT_Begin MQTT_CONNECT
	movlw	16
	banksel	MQTTTYPE
	movwf	MQTTTYPE,BANKED
	banksel	0
	call	MQTT_BEGIN
;MQTT_Put 0 : MQTT_Put 4
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 0 : MQTT_Put 4
	movlw	4
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 77 : MQTT_Put 81 : MQTT_Put 84 : MQTT_Put 84
	movlw	77
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 77 : MQTT_Put 81 : MQTT_Put 84 : MQTT_Put 84
	movlw	81
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 77 : MQTT_Put 81 : MQTT_Put 84 : MQTT_Put 84
	movlw	84
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 77 : MQTT_Put 81 : MQTT_Put 84 : MQTT_Put 84
	movlw	84
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 4
	movlw	4
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 0xE6
	movlw	230
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 0 : MQTT_Put MQTT_KEEPALIVE_S
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 0 : MQTT_Put MQTT_KEEPALIVE_S
	movlw	60
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_PutString MQTT_CLIENT_ID
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable76
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable76
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable76
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*9
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_PutString MQTT_STATUS_TOPIC
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable77
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable77
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable77
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*16
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_PutString "offline"
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable135
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable135
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable135
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*7
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_PutString MQTT_USER
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable12
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable12
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable12
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*8
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_PutString MQTT_PASSWORD
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable13
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable13
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable13
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*8
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_Send
	bra	MQTT_SEND

;********************************************************************************

;Source: ENC28J60_MQTT.h (248)
MQTT_SENDDISCOVERY
;PUBLISH, QoS 0, retain (0x31): the discovery topic, then MQTT_DiscoveryLength bytes from the program.
;Remaining length = 2 + topic + payload, in one byte below 128, else two (7 bits each, low part first)
;Dim MqttDiscRemaining As Word
;Dim MqttDiscTopic As String * 48
;Dim MqttDiscIndex As Byte
;MqttDiscTopic = MQTT_DISCOVERY_TOPIC
	lfsr	1,MQTTDISCTOPIC
	movlw	low StringTable14
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable14
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable14
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
;MQTT_TxExtra = MQTT_DiscoveryLength
	rcall	FN_MQTT_DISCOVERYLENGTH
	movff	MQTT_DISCOVERYLENGTH,MQTT_TXEXTRA
	movff	MQTT_DISCOVERYLENGTH_H,MQTT_TXEXTRA_H
;MqttDiscRemaining = 2 + Len(MqttDiscTopic) + MQTT_TxExtra
	movlw	low MQTTDISCTOPIC
	banksel	SYSLENTEMPHANDLER
	movwf	SysLENTEMPHandler,BANKED
	movlw	high MQTTDISCTOPIC
	movwf	SysLENTEMPHandler_H,BANKED
	banksel	0
	call	FN_LEN
	movlw	2
	banksel	LEN
	addwf	LEN,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	clrf	SysTemp2_H,BANKED
	btfsc	STATUS,C,ACCESS
	incf	SysTemp2_H,F,BANKED
	banksel	MQTT_TXEXTRA
	movf	MQTT_TXEXTRA,W,BANKED
	banksel	SYSTEMP2
	addwf	SysTemp2,W,BANKED
	banksel	MQTTDISCREMAINING
	movwf	MQTTDISCREMAINING,BANKED
	movf	MQTT_TXEXTRA_H,W,BANKED
	banksel	SYSTEMP2_H
	addwfc	SysTemp2_H,W,BANKED
	banksel	MQTTDISCREMAINING_H
	movwf	MQTTDISCREMAINING_H,BANKED
;MQTT_TxLength = 0
	clrf	MQTT_TXLENGTH,BANKED
;MQTT_Put 0x31
	movlw	49
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;If MqttDiscRemaining < 128 Then
	movff	MQTTDISCREMAINING,SysWORDTempA
	movff	MQTTDISCREMAINING_H,SysWORDTempA_H
	movlw	128
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE213_1
;MQTT_Put MqttDiscRemaining
	movff	MQTTDISCREMAINING,MQTTBYTE
	rcall	MQTT_PUT
;Else
	bra	ENDIF213
ELSE213_1
;MQTT_Put (MqttDiscRemaining And 127) Or 128
	movlw	127
	banksel	MQTTDISCREMAINING
	andwf	MQTTDISCREMAINING,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	clrf	SysTemp2_H,BANKED
	movlw	128
	iorwf	SysTemp2,W,BANKED
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put MqttDiscRemaining / 128
	movff	MQTTDISCREMAINING,SysWORDTempA
	movff	MQTTDISCREMAINING_H,SysWORDTempA_H
	movlw	128
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSDIVSUB16
	movff	SysWORDTempA,MQTTBYTE
	rcall	MQTT_PUT
;End If
ENDIF213
;MQTT_Put 0
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put Len(MqttDiscTopic)
	movlw	low MQTTDISCTOPIC
	banksel	SYSLENTEMPHANDLER
	movwf	SysLENTEMPHandler,BANKED
	movlw	high MQTTDISCTOPIC
	movwf	SysLENTEMPHandler_H,BANKED
	banksel	0
	call	FN_LEN
	movff	LEN,MQTTBYTE
	rcall	MQTT_PUT
;For MqttDiscIndex = 1 To Len(MqttDiscTopic)
	movlw	low MQTTDISCTOPIC
	banksel	SYSLENTEMPHANDLER
	movwf	SysLENTEMPHandler,BANKED
	movlw	high MQTTDISCTOPIC
	movwf	SysLENTEMPHandler_H,BANKED
	banksel	0
	call	FN_LEN
;Legacy method
	banksel	MQTTDISCINDEX
	clrf	MQTTDISCINDEX,BANKED
	movlw	1
	banksel	LEN
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd18
SysForLoop18
	banksel	MQTTDISCINDEX
	incf	MQTTDISCINDEX,F,BANKED
;MQTT_Put MqttDiscTopic(MqttDiscIndex)
	lfsr	0,MQTTDISCTOPIC
	movf	MQTTDISCINDEX,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,MQTTBYTE
	banksel	0
	rcall	MQTT_PUT
;Next
	banksel	LEN
	movf	LEN,W,BANKED
	banksel	MQTTDISCINDEX
	subwf	MQTTDISCINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop18
SysForLoopEnd18
;The header is complete: hand header + payload to TCP (not MQTT_Send, which fills in a one-byte length)
;TCP_ClientSend MQTT_TxLength + MQTT_TxExtra
	banksel	MQTT_TXEXTRA
	movf	MQTT_TXEXTRA,W,BANKED
	addwf	MQTT_TXLENGTH,W,BANKED
	banksel	TCPCLIENTLENGTH
	movwf	TCPCLIENTLENGTH,BANKED
	clrf	SysTemp3,BANKED
	banksel	MQTT_TXEXTRA_H
	movf	MQTT_TXEXTRA_H,W,BANKED
	banksel	SYSTEMP3
	addwfc	SysTemp3,W,BANKED
	movwf	TCPCLIENTLENGTH_H,BANKED
	banksel	0
	call	TCP_CLIENTSEND
;MQTT_QuietSeconds = 0
	banksel	MQTT_QUIETSECONDS
	clrf	MQTT_QUIETSECONDS,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_MQTT.h (276)
MQTT_SENDONLINE
;PUBLISH, QoS 0, retain (0x31): "online" on the status topic
;MQTT_Begin 0x31
	movlw	49
	banksel	MQTTTYPE
	movwf	MQTTTYPE,BANKED
	banksel	0
	call	MQTT_BEGIN
;MQTT_PutString MQTT_STATUS_TOPIC
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable77
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable77
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable77
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*16
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_Put 111 : MQTT_Put 110 : MQTT_Put 108 : MQTT_Put 105 : MQTT_Put 110 : MQTT_Put 101
	movlw	111
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 111 : MQTT_Put 110 : MQTT_Put 108 : MQTT_Put 105 : MQTT_Put 110 : MQTT_Put 101
	movlw	110
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 111 : MQTT_Put 110 : MQTT_Put 108 : MQTT_Put 105 : MQTT_Put 110 : MQTT_Put 101
	movlw	108
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 111 : MQTT_Put 110 : MQTT_Put 108 : MQTT_Put 105 : MQTT_Put 110 : MQTT_Put 101
	movlw	105
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 111 : MQTT_Put 110 : MQTT_Put 108 : MQTT_Put 105 : MQTT_Put 110 : MQTT_Put 101
	movlw	110
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 111 : MQTT_Put 110 : MQTT_Put 108 : MQTT_Put 105 : MQTT_Put 110 : MQTT_Put 101
	movlw	101
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Send
	bra	MQTT_SEND

;********************************************************************************

;Source: ENC28J60_MQTT.h (284)
MQTT_SENDPING
;MQTT_Begin MQTT_PINGREQ
	movlw	192
	banksel	MQTTTYPE
	movwf	MQTTTYPE,BANKED
	banksel	0
	call	MQTT_BEGIN
;MQTT_Send
	bra	MQTT_SEND

;********************************************************************************

;Source: ENC28J60_MQTT.h (230)
MQTT_SENDSUBSCRIBE
;SUBSCRIBE: packet id 1, the command topic filter, QoS 0
;MQTT_Begin MQTT_SUBSCRIBE
	movlw	130
	banksel	MQTTTYPE
	movwf	MQTTTYPE,BANKED
	banksel	0
	call	MQTT_BEGIN
;MQTT_Put 0 : MQTT_Put 1
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Put 0 : MQTT_Put 1
	movlw	1
	banksel	MQTTBYTE
	movwf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_PutString MQTT_TOPIC_COMMAND
	lfsr	1,SYSSTRINGPARAM5
	movlw	low StringTable79
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable79
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable79
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM5
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM5
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM5*15
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_Put 0
	banksel	MQTTBYTE
	clrf	MQTTBYTE,BANKED
	banksel	0
	rcall	MQTT_PUT
;MQTT_Send
	bra	MQTT_SEND

;********************************************************************************

;Source: ENC28J60_MQTT.h (239)
MQTT_SENDVALUES
;PUBLISH, QoS 0: the values topic, then the payload the program writes
;MQTT_Begin MQTT_PUBLISH
	movlw	48
	banksel	MQTTTYPE
	movwf	MQTTTYPE,BANKED
	banksel	0
	call	MQTT_BEGIN
;MQTT_PutString MQTT_TOPIC_VALUES
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable78
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable78
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable78
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSMQTTTEXTHANDLER
	movwf	SysMQTTTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysMQTTTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*16
	banksel	0
	rcall	MQTT_PUTSTRING
;MQTT_BuildValues
	call	MQTT_BUILDVALUES
;MQTT_Send
	bra	MQTT_SEND

;********************************************************************************

;Source: ENC28J60_MQTT.h (138)
MQTT_TICK
;Once a second: open the connection, watch the handshake, publish, keep alive
;Dim MqttTcpState As Byte
;MqttTcpState = TCP_ClientState
	call	FN_TCP_CLIENTSTATE
	movff	TCP_CLIENTSTATE,MQTTTCPSTATE
;The TCP connection is gone: start again later
;If MqttTcpState = TCP_LISTEN Then
	banksel	MQTTTCPSTATE
	movf	MQTTTCPSTATE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF198
;If MQTT_State <> MQTT_OFFLINE Then
	movf	MQTT_STATE,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF205
;MQTT_State = MQTT_OFFLINE
	clrf	MQTT_STATE,BANKED
;MQTT_RetryLeft = MQTT_RETRY_S
	movlw	10
	movwf	MQTT_RETRYLEFT,BANKED
;CONSOLE_Print "MQTT lost" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable134
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable134
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable134
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "MQTT lost" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;End If
ENDIF205
;MQTT_RetryLeft--
	banksel	MQTT_RETRYLEFT
	decf	MQTT_RETRYLEFT,F,BANKED
;If MQTT_RetryLeft = 0 Then
	movf	MQTT_RETRYLEFT,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF206
;MQTT_RetryLeft = MQTT_RETRY_S
	movlw	10
	movwf	MQTT_RETRYLEFT,BANKED
;TCP_Connect MQTT_BROKER1, MQTT_BROKER2, MQTT_BROKER3, MQTT_BROKER4, MQTT_PORT
	movlw	192
	banksel	TCPCON1
	movwf	TCPCON1,BANKED
	movlw	168
	movwf	TCPCON2,BANKED
	clrf	TCPCON3,BANKED
	movlw	126
	movwf	TCPCON4,BANKED
	movlw	91
	movwf	TCPCONPORT,BANKED
	movlw	7
	movwf	TCPCONPORT_H,BANKED
	banksel	0
	call	TCP_CONNECT
;MQTT_State = MQTT_TCP_OPENING
	movlw	1
	banksel	MQTT_STATE
	movwf	MQTT_STATE,BANKED
;MQTT_WaitLeft = MQTT_RETRY_S
	movlw	10
	movwf	MQTT_WAITLEFT,BANKED
;End If
ENDIF206
;Exit Sub
	banksel	0
	return
;End If
ENDIF198
;TCP open: log in
;If MQTT_State = MQTT_TCP_OPENING Then
	decf	MQTT_STATE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF199
;If MqttTcpState = TCP_ESTABLISHED Then
	movlw	2
	subwf	MQTTTCPSTATE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF207
;MQTT_SendConnect
	banksel	0
	rcall	MQTT_SENDCONNECT
;MQTT_State = MQTT_CONNECTING
	movlw	2
	banksel	MQTT_STATE
	movwf	MQTT_STATE,BANKED
;MQTT_WaitLeft = MQTT_RETRY_S
	movlw	10
	movwf	MQTT_WAITLEFT,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF207
;End If
ENDIF199
;Handshake taking too long: give up on this connection
;If MQTT_State <> MQTT_READY Then
	movlw	4
	subwf	MQTT_STATE,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF200
;MQTT_WaitLeft--
	decf	MQTT_WAITLEFT,F,BANKED
;If MQTT_WaitLeft = 0 Then TCP_ClientClose
	movf	MQTT_WAITLEFT,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF208
;If MQTT_WaitLeft = 0 Then TCP_ClientClose
	banksel	0
	call	TCP_CLIENTCLOSE
;If MQTT_WaitLeft = 0 Then TCP_ClientClose
ENDIF208
;Exit Sub
	banksel	0
	return
;End If
ENDIF200
;Ready: first the discovery message (once per connection), then the values every MQTT_PUBLISH_S seconds,
;PINGREQ when quiet for half the keep-alive time
;MQTT_QuietSeconds++
	incf	MQTT_QUIETSECONDS,F,BANKED
;If MQTT_AnnouncePending = 1 Then
	decf	MQTT_ANNOUNCEPENDING,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF201
;If TCP_ClientBusy = 0 Then
	banksel	0
	call	FN_TCP_CLIENTBUSY
	banksel	TCP_CLIENTBUSY
	movf	TCP_CLIENTBUSY,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF209
;MQTT_SendDiscovery
	banksel	0
	rcall	MQTT_SENDDISCOVERY
;MQTT_AnnouncePending = 0
	banksel	MQTT_ANNOUNCEPENDING
	clrf	MQTT_ANNOUNCEPENDING,BANKED
;End If
ENDIF209
;Exit Sub
	banksel	0
	return
;End If
ENDIF201
;Then "online" (after the discovery message, so Home Assistant knows the availability topic first)
;If MQTT_OnlinePending = 1 Then
	decf	MQTT_ONLINEPENDING,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF202
;If TCP_ClientBusy = 0 Then
	banksel	0
	call	FN_TCP_CLIENTBUSY
	banksel	TCP_CLIENTBUSY
	movf	TCP_CLIENTBUSY,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF210
;MQTT_SendOnline
	banksel	0
	rcall	MQTT_SENDONLINE
;MQTT_OnlinePending = 0
	banksel	MQTT_ONLINEPENDING
	clrf	MQTT_ONLINEPENDING,BANKED
;End If
ENDIF210
;Exit Sub
	banksel	0
	return
;End If
ENDIF202
;MQTT_PublishLeft--
	decf	MQTT_PUBLISHLEFT,F,BANKED
;If MQTT_PublishLeft = 0 Then
	movf	MQTT_PUBLISHLEFT,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF203
;MQTT_PublishLeft = MQTT_PUBLISH_S
	movlw	5
	movwf	MQTT_PUBLISHLEFT,BANKED
;If TCP_ClientBusy = 0 Then MQTT_SendValues
	banksel	0
	call	FN_TCP_CLIENTBUSY
	banksel	TCP_CLIENTBUSY
	movf	TCP_CLIENTBUSY,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF211
;If TCP_ClientBusy = 0 Then MQTT_SendValues
	banksel	0
	rcall	MQTT_SENDVALUES
;If TCP_ClientBusy = 0 Then MQTT_SendValues
ENDIF211
;End If
ENDIF203
;If MQTT_QuietSeconds >= MQTT_KEEPALIVE_S / 2 Then
	movff	MQTT_QUIETSECONDS,SysBYTETempA
	movlw	30
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF204
;If TCP_ClientBusy = 0 Then MQTT_SendPing
	call	FN_TCP_CLIENTBUSY
	banksel	TCP_CLIENTBUSY
	movf	TCP_CLIENTBUSY,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF212
;If TCP_ClientBusy = 0 Then MQTT_SendPing
	banksel	0
	rcall	MQTT_SENDPING
;If TCP_ClientBusy = 0 Then MQTT_SendPing
ENDIF212
;End If
ENDIF204
	banksel	0
	return

;********************************************************************************

;Source: millis.h (282)
MSCTR_INT_HDLR
;dim MsCtr_ as Long
;Call_SetTimer_Millis_macro
;SetTimer_Millis  SCRIPT_TMR0INITVAL + MILLIS_TIMER_VALUE_ADJUST   ' Reset Inital Counter value
;Macro Source: millis.h (576)
;Handle chips with TMR0H
;USe default 8-bit mode
;TMR0L = TMRValueMillis
	movlw	6
	banksel	TMR0L
	movwf	TMR0L,BANKED
;MsCtr_ = MsCtr_ + 1
	banksel	MSCTR_
	incf	MSCTR_,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	MSCTR__H,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	MSCTR__U,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	MSCTR__E,F,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (915)
NET_SETIP
;Net_IP1 = SetIP1 : Net_IP2 = SetIP2 : Net_IP3 = SetIP3 : Net_IP4 = SetIP4
	movff	SETIP1,NET_IP1
;Net_IP1 = SetIP1 : Net_IP2 = SetIP2 : Net_IP3 = SetIP3 : Net_IP4 = SetIP4
	movff	SETIP2,NET_IP2
;Net_IP1 = SetIP1 : Net_IP2 = SetIP2 : Net_IP3 = SetIP3 : Net_IP4 = SetIP4
	movff	SETIP3,NET_IP3
;Net_IP1 = SetIP1 : Net_IP2 = SetIP2 : Net_IP3 = SetIP3 : Net_IP4 = SetIP4
	movff	SETIP4,NET_IP4
;WIZ_SetIP SetIP1, SetIP2, SetIP3, SetIP4
	movff	SETIP1,WIZIP1
	movff	SETIP2,WIZIP2
	movff	SETIP3,WIZIP3
	movff	SETIP4,WIZIP4
	goto	WIZ_SETIP

;********************************************************************************

PAGECONFIG1
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	225
	movwf	SysWORDTempB,ACCESS
	movlw	7
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGECONFIG1
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGECONFIG1
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGECONFIG1
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGECONFIG1
	db	224,60,33,68,79,67,84,89,80,69,32,104,116,109,108,62,60,104,116,109,108,62,60,104
	db	101,97,100,62,60,109,101,116,97,32,110,97,109,101,61,34,118,105,101,119,112,111
	db	114,116,34,32,99,111,110,116,101,110,116,61,34,119,105,100,116,104,61,100,101,118
	db	105,99,101,45,119,105,100,116,104,44,105,110,105,116,105,97,108,45,115,99,97,108
	db	101,61,49,34,62,60,108,105,110,107,32,114,101,108,61,34,105,99,111,110,34,32
	db	104,114,101,102,61,34,100,97,116,97,58,44,34,62,60,116,105,116,108,101,62,87,73,90
	db	110,101,116,32,99,111,110,102,105,103,117,114,97,116,105,111,110,60,47,116,105,116
	db	108,101,62,60,115,116,121,108,101,62,98,111,100,121,123,102,111,110,116,45,102,97
	db	109,105,108,121,58,115,121,115,116,101,109,45,117,105,44,115,97,110,115,45,115,101
	db	114,105,102,59,98,97,99,107,103,114,111,117,110,100,58,35,48,102,49,55,50,97,59,99
	db	111,108,111,114,58,35,101,50,101,56,102,48,59,109,97,114,103,105,110,58,48,59
	db	112,97,100,100,105,110,103,58,49,54,112,120,125,104,49,123,102,111,110,116,45,115
	db	105,122,101,58,50,48,112,120,59,109,97,114,103,105,110,58,48,125,104,50,123,102
	db	111,110,116,45,115,105,122,101,58,49,51,112,120,59,99,111,108,111,114,58,35,57
	db	52,97,51,98,56,59,109,97,114,103,105,110,58,48,32,48,32,56,112,120,125,46,115,123
	db	99,111,108,111,114,58,35,57,52,97,51,98,56,59,102,111,110,116,45,115,105,122
	db	101,58,49,51,112,120,59,109,97,114,103,105,110,58,52,112,120,32,48,32,49,54,112,120
	db	125,46,103,123,100,105,115,112,108,97,121,58,103,114,105,100,59,103,114,105,100,45
	db	116,101,109,112,108,97,116,101,45,99,111,108,117,109,110,115,58,114,101,112,101,97
	db	116,40,97,117,116,111,45,102,105,116,44,109,105,110,109,97,120,40,51,48,48,112
	db	120,44,49,102,114,41,41,59,103,97,112,58,49,50,112,120,125,46,99,123,98,97,99,107
	db	103,114,111,117,110,100,58,35,49,101,50,57,51,98,59,98,111,114,100,101,114,45
	db	114,97,100,105,117,115,58,49,50,112,120,59,112,97,100,100,105,110,103,58,49,52
	db	112,120,125,46,114,123,100,105,115,112,108,97,121,58,102,108,101,120,59,97,108,105
	db	103,110,45,105,116,101,109,115,58,99,101,110,116,101,114,59,103,97,112,58,49,48
	db	112,120,59,109,97,114,103,105,110,58,54,112,120,32,48,59,102,111,110,116,45,115
	db	105,122,101,58,49,52,112,120,125,46,114,32,98,123,119,105,100,116,104,58,57,48
	db	112,120,125,46,114,32,105,123,99,111,108,111,114,58,35,57,52,97,51,98,56,59,102,111
	db	110,116,45,115,105,122,101,58,49,50,112,120,59,102,111,110,116,45,115,116,121,108
	db	101,58,110,111,114,109,97,108,125,46,111,102,102,44,46,111,110,123,109,97,114,103
	db	105,110,45,108,101,102,116,58,97,117,116,111,59,112,97,100,100,105,110,103,58,50
	db	112,120,32,49,48,112,120,59,98,111,114,100,101,114,45,114,97,100,105,117,115,58
	db	49,48,112,120,59,102,111,110,116,45,115,105,122,101,58,49,50,112,120,59,98,97
	db	99,107,103,114,111,117,110,100,58,35,51,51,52,49,53,53,125,46,111,110,123,98,97,99
	db	107,103,114,111,117,110,100,58,35,50,50,99,53,53,101,59,99,111,108,111,114,58
	db	35,48,53,50,101,49,54,125,46,118,123,109,97,114,103,105,110,45,108,101,102,116
	db	58,97,117,116,111,125,97,123,99,111,108,111,114,58,35,51,56,98,100,102,56,59
	db	116,101,120,116,45,100,101,99,111,114,97,116,105,111,110,58,110,111,110,101,59,102
	db	111,110,116,45,115,105,122,101,58,49,50,112,120,59,98,111,114,100,101,114,58,49
	db	112,120,32,115,111,108,105,100,59,98,111,114,100,101,114,45,114,97,100,105,117,115
	db	58,56,112,120,59,112,97,100,100,105,110,103,58,50,112,120,32,49,48,112,120,125
	db	60,47,115,116,121,108,101,62,60,47,104,101,97,100,62,60,98,111,100,121,62,60
	db	104,49,62,67,111,110,102,105,103,117,114,97,116,105,111,110,60,47,104,49,62,60
	db	100,105,118,32,99,108,97,115,115,61,34,115,34,62,77,111,100,117,108,101,115,32
	db	99,104,111,115,101,110,32,119,105,116,104,32,116,104,101,32,83,84,65,67,75,95
	db	32,115,119,105,116,99,104,101,115,32,119,104,101,110,32,99,111,109,112,105,108,105
	db	110,103,32,38,109,105,100,100,111,116,59,32,60,97,32,104,114,101,102,61,34,47
	db	34,62,68,97,115,104,98,111,97,114,100,60,47,97,62,32,60,97,32,104,114,101,102,61
	db	34,47,115,34,62,83,111,108,117,116,105,111,110,60,47,97,62,60,47,100,105,118,62,60
	db	100,105,118,32,99,108,97,115,115,61,34,103,34,62,60,100,105,118,32,99,108,97
	db	115,115,61,34,99,34,62,60,104,50,62,78,69,84,87,79,82,75,60,47,104,50,62,60,100,105
	db	118,32,105,100,61,34,110,101,116,34,62,60,47,100,105,118,62,60,47,100,105,118
	db	62,60,100,105,118,32,99,108,97,115,115,61,34,99,34,62,60,104,50,62,84,67,80,47
	db	73,80,32,83,84,65,67,75,60,47,104,50,62,60,100,105,118,32,105,100,61,34,109,111
	db	100,34,62,60,47,100,105,118,62,60,47,100,105,118,62,60,47,100,105,118,62,60,115,99
	db	114,105,112,116,62,118,97,114,32,73,67,77,80,95,71,67,66,95,66,89,84,69,61,0,59,118
	db	97,114,32,80,73,78,71,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,85,68,80
	db	95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,69,67,72,79,95,71,67,66,95,66
	db	89,84,69,61,0,59,118,97,114,32,83,89,83,76,79,71,95,71,67,66,95,66,89,84,69,61
	db	0,59,118,97,114,32,83,78,84,80,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32
	db	68,72,67,80,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,68,78,83,95,71,67
	db	66,95,66,89,84,69,61,0,59,118,97,114,32,84,67,80,95,71,67,66,95,66,89,84,69,61
	db	0,59,118,97,114,32,72,84,84,80,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32
	db	83,84,65,84,83,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,73,80,49,95,71
	db	67,66,95,66,89,84,69,61,0,59,118,97,114,32,73,80,50,95,71,67,66,95,66,89,84,69
	db	61,0,59,118,97,114,32,73,80,51,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32
	db	73,80,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,77,65,83,75,49,95,71
	db	67,66,95,66,89,84,69,61,0,59,118,97,114,32,77,65,83,75,50,95,71,67,66,95,66,89
	db	84,69,61,0,59,118,97,114,32,77,65,83,75,51,95,71,67,66,95,66,89,84,69,61,0,59
	db	118,97,114,32,77,65,83,75,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,71
	db	87,49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,71,87,50,95,71,67,66,95
	db	66,89,84,69,61,0,59,118,97,114,32,71,87,51,95,71,67,66,95,66,89,84,69,61,0,59
	db	118,97,114,32,71,87,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,68,78,83
	db	49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,68,78,83,50,95,71,67,66,95
	db	66,89,84,69,61,0,59,118,97,114,32,68,78,83,51,95,71,67,66,95,66,89,84,69,61,0
	db	59,118,97,114,32,68,78,83,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,77
	db	65,67,49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,77,65,67,50,95,71,67
	db	66,95,66,89,84,69,61,0,59,118,97,114,32,77,65,67,51,95,71,67,66,95,66,89,84,69
	db	61,0,59,118,97,114,32,77,65,67,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,77,65,67,53,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,77,65,67,54,95
	db	71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,76,69,65,83,69,95,71,67,66,95,66
	db	89,84,69,61,0,59,118,97,114,32,77,81,84,84,95,71,67,66,95,66,89,84,69,61,0,59
	db	118,97,114,32,67,79,78,83,79,76,69,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,83,69,82,85,68,80,95,71,67,66,95,66,89,84,69,61,0,59,102,117,110,99,116,105,111
	db	110,32,114,111,119,40,110,97,109,101,44,32,116,101,120,116,44,32,111,110,41,32
	db	123

;********************************************************************************

PAGECONFIG1_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGECONFIG1_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGECONFIG1_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGECONFIG1_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGECONFIG1_H
	db	7

;********************************************************************************

PAGECONFIG2
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	224
	movwf	SysWORDTempB,ACCESS
	movlw	7
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGECONFIG2
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGECONFIG2
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGECONFIG2
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGECONFIG2
	db	223,32,32,114,101,116,117,114,110,32,39,60,100,105,118,32,99,108,97,115,115,61
	db	34,114,34,62,60,98,62,39,32,43,32,110,97,109,101,32,43,32,39,60,47,98,62,60,105,62
	db	39,32,43,32,116,101,120,116,32,43,32,39,60,47,105,62,60,115,112,97,110,32,99,108
	db	97,115,115,61,34,39,32,43,32,40,111,110,32,63,32,39,111,110,34,62,79,78,39,32
	db	58,32,39,111,102,102,34,62,79,70,70,39,41,32,43,32,39,60,47,115,112,97,110,62
	db	60,47,100,105,118,62,39,59,125,102,117,110,99,116,105,111,110,32,99,111,110,114
	db	111,119,40,110,41,32,123,32,32,118,97,114,32,107,105,110,100,32,61,32,91,39,104,101
	db	97,100,108,101,115,115,39,44,32,39,115,101,114,105,97,108,32,112,111,114,116,39
	db	44,32,39,84,67,80,32,116,101,114,109,105,110,97,108,44,32,116,101,108,110,101
	db	116,32,112,111,114,116,32,50,51,39,93,59,32,32,114,101,116,117,114,110,32,39,60,100
	db	105,118,32,99,108,97,115,115,61,34,114,34,62,60,98,62,67,79,78,83,79,76,69,60
	db	47,98,62,60,105,62,39,32,43,32,107,105,110,100,91,110,93,32,43,32,39,60,47,105
	db	62,60,115,112,97,110,32,99,108,97,115,115,61,34,39,32,43,32,40,110,32,63,32,39
	db	111,110,34,62,79,78,39,32,58,32,39,111,102,102,34,62,79,70,70,39,41,32,43,32,39,60
	db	47,115,112,97,110,62,60,47,100,105,118,62,39,59,125,102,117,110,99,116,105,111
	db	110,32,105,110,102,111,40,110,97,109,101,44,32,118,97,108,117,101,41,32,123,32
	db	32,114,101,116,117,114,110,32,39,60,100,105,118,32,99,108,97,115,115,61,34,114
	db	34,62,60,98,62,39,32,43,32,110,97,109,101,32,43,32,39,60,47,98,62,60,115,112,97,110
	db	32,99,108,97,115,115,61,34,118,34,62,39,32,43,32,118,97,108,117,101,32,43,32,39
	db	60,47,115,112,97,110,62,60,47,100,105,118,62,39,59,125,102,117,110,99,116,105
	db	111,110,32,105,112,40,97,44,32,98,44,32,99,44,32,100,41,32,123,32,32,114,101,116
	db	117,114,110,32,97,32,43,32,39,46,39,32,43,32,98,32,43,32,39,46,39,32,43,32,99,32
	db	43,32,39,46,39,32,43,32,100,59,125,102,117,110,99,116,105,111,110,32,104,101
	db	120,40,110,41,32,123,32,32,114,101,116,117,114,110,32,40,39,48,39,32,43,32,110,46
	db	116,111,83,116,114,105,110,103,40,49,54,41,41,46,115,108,105,99,101,40,45,50,41,46
	db	116,111,85,112,112,101,114,67,97,115,101,40,41,59,125,100,111,99,117,109,101,110
	db	116,46,103,101,116,69,108,101,109,101,110,116,66,121,73,100,40,39,109,111,100,39
	db	41,46,105,110,110,101,114,72,84,77,76,32,61,32,32,114,111,119,40,39,83,80,73,32
	db	68,114,105,118,101,114,39,44,32,39,87,73,90,110,101,116,32,87,53,50,48,48,32,47
	db	32,87,53,53,48,48,44,32,115,111,99,107,101,116,115,39,44,32,49,41,32,43,32,32
	db	114,111,119,40,39,65,82,80,39,44,32,39,105,110,32,116,104,101,32,87,73,90,110,101
	db	116,32,99,104,105,112,39,44,32,49,41,32,43,32,32,99,111,110,114,111,119,40,67,79
	db	78,83,79,76,69,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39,68,72
	db	67,80,39,44,32,39,97,100,100,114,101,115,115,32,102,114,111,109,32,116,104,101
	db	32,114,111,117,116,101,114,39,44,32,68,72,67,80,95,71,67,66,95,66,89,84,69,41
	db	32,43,32,32,114,111,119,40,39,68,78,83,39,44,32,39,104,111,115,116,32,110,97,109
	db	101,115,39,44,32,68,78,83,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40
	db	39,69,67,72,79,39,44,32,39,85,68,80,32,101,99,104,111,44,32,112,111,114,116,32
	db	55,39,44,32,69,67,72,79,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40
	db	39,72,84,84,80,39,44,32,39,116,104,105,115,32,119,101,98,32,115,101,114,118,101,114
	db	39,44,32,72,84,84,80,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39
	db	73,67,77,80,39,44,32,39,97,110,115,119,101,114,115,32,112,105,110,103,39,44,32,73
	db	67,77,80,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39,73,80,118,52
	db	39,44,32,39,105,110,32,116,104,101,32,87,73,90,110,101,116,32,99,104,105,112,39,44
	db	32,49,41,32,43,32,32,114,111,119,40,39,77,81,84,84,39,44,32,39,109,101,115,115
	db	97,103,101,115,32,116,111,32,72,111,109,101,32,65,115,115,105,115,116,97,110,116
	db	39,44,32,77,81,84,84,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39
	db	80,73,78,71,39,44,32,39,112,105,110,103,115,32,111,116,104,101,114,32,104,111
	db	115,116,115,39,44,32,80,73,78,71,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111
	db	119,40,39,83,69,82,73,65,76,32,85,68,80,39,44,32,39,83,101,114,105,97,108,32,85,68
	db	80,58,53,48,48,48,49,32,66,114,105,100,103,101,39,44,32,83,69,82,85,68,80,95,71,67
	db	66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39,83,78,84,80,39,44,32,39,116,105
	db	109,101,32,102,114,111,109,32,97,32,116,105,109,101,32,115,101,114,118,101,114,39
	db	44,32,83,78,84,80,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39,83
	db	84,65,84,83,39,44,32,39,115,116,97,116,105,115,116,105,99,115,32,99,111,117,110,116
	db	101,114,115,39,44,32,83,84,65,84,83,95,71,67,66,95,66,89,84,69,41,32,43,32,32,114
	db	111,119,40,39,83,89,83,76,79,71,39,44,32,39,109,101,115,115,97,103,101,115,32,116
	db	111,32,97,32,108,111,103,32,115,101,114,118,101,114,39,44,32,83,89,83,76,79,71,95
	db	71,67,66,95,66,89,84,69,41,32,43,32,32,114,111,119,40,39,84,67,80,39,44,32,39,99
	db	111,110,110,101,99,116,105,111,110,115,39,44,32,84,67,80,95,71,67,66,95,66,89,84
	db	69,41,32,43,32,32,114,111,119,40,39,85,68,80,39,44,32,39,100,97,116,97,103,114
	db	97,109,115,39,44,32,85,68,80,95,71,67,66,95,66,89,84,69,41,59,100,111,99,117
	db	109,101,110,116,46,103,101,116,69,108,101,109,101,110,116,66,121,73,100,40,39,110
	db	101,116,39,41,46,105,110,110,101,114,72,84,77,76,32,61,32,32,105,110,102,111,40,39
	db	73,80,39,44,32,105,112,40,73,80,49,95,71,67,66,95,66,89,84,69,44,32,73,80,50,95
	db	71,67,66,95,66,89,84,69,44,32,73,80,51,95,71,67,66,95,66,89,84,69,44,32,73,80
	db	52,95,71,67,66,95,66,89,84,69,41,41,32,43,32,32,105,110,102,111,40,39,77,97,115,107
	db	39,44,32,105,112,40,77,65,83,75,49,95,71,67,66,95,66,89,84,69,44,32,77,65,83,75
	db	50,95,71,67,66,95,66,89,84,69,44,32,77,65,83,75,51,95,71,67,66,95,66,89,84,69
	db	44,32,77,65,83,75,52,95,71,67,66,95,66,89,84,69,41,41,32,43,32,32,105,110,102,111
	db	40,39,71,97,116,101,119,97,121,39,44,32,105,112,40,71,87,49,95,71,67,66,95,66
	db	89,84,69,44,32,71,87,50,95,71,67,66,95,66,89,84,69,44,32,71,87,51,95,71,67,66
	db	95,66,89,84,69,44,32,71,87,52,95,71,67,66,95,66,89,84,69,41,41,32,43,32,32,105
	db	110,102,111,40,39,68,78,83,39,44,32,105,112,40,68,78,83,49,95,71,67,66,95,66,89,84
	db	69,44,32,68,78,83,50,95,71,67,66,95,66,89,84,69,44,32,68,78,83,51,95,71,67,66
	db	95,66,89,84,69,44,32,68,78,83,52,95,71,67,66,95,66,89,84,69,41,41,32,43,32,32
	db	105,110,102,111,40,39,77,65,67,39,44,32,104,101,120,40,77,65,67,49,95,71,67,66
	db	95,66,89,84,69,41,32,43,32,39,58,39,32,43,32,104,101,120,40,77,65,67,50,95,71,67
	db	66,95,66,89,84,69,41,32,43,32,39,58,39,32,43,32,104,101,120,40,77,65,67,51,95,71
	db	67,66,95,66,89,84,69,41,32,43,32,39,58,39,32,43,32,104,101,120,40,77,65,67,52,95
	db	71,67,66,95,66,89,84,69,41,32,43,32,39,58,39,32,43,32,104,101,120,40,77,65,67,53
	db	95,71,67,66,95,66,89,84,69,41,32,43,32,39,58,39,32,43,32,104,101,120,40,77,65,67
	db	54,95,71,67,66,95,66,89,84,69,41,41,32,43

;********************************************************************************

PAGECONFIG2_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGECONFIG2_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGECONFIG2_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGECONFIG2_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGECONFIG2_H
	db	7

;********************************************************************************

PAGECONFIG3
	movlw	83
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGECONFIG3
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGECONFIG3
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGECONFIG3
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGECONFIG3
	db	82,32,32,105,110,102,111,40,39,65,100,100,114,101,115,115,39,44,32,76,69,65,83,69
	db	95,71,67,66,95,66,89,84,69,32,63,32,39,68,72,67,80,32,108,101,97,115,101,39,32,58
	db	32,39,102,105,120,101,100,39,41,59,60,47,115,99,114,105,112,116,62,60,47,98,111,100
	db	121,62,60,47,104,116,109,108,62

;********************************************************************************

PAGEHOME1
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	229
	movwf	SysWORDTempB,ACCESS
	movlw	7
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGEHOME1
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGEHOME1
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGEHOME1
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGEHOME1
	db	228,60,33,68,79,67,84,89,80,69,32,104,116,109,108,62,60,104,116,109,108,62,60,104
	db	101,97,100,62,60,109,101,116,97,32,110,97,109,101,61,34,118,105,101,119,112,111
	db	114,116,34,32,99,111,110,116,101,110,116,61,34,119,105,100,116,104,61,100,101,118
	db	105,99,101,45,119,105,100,116,104,44,105,110,105,116,105,97,108,45,115,99,97,108
	db	101,61,49,34,62,60,108,105,110,107,32,114,101,108,61,34,105,99,111,110,34,32
	db	104,114,101,102,61,34,100,97,116,97,58,44,34,62,60,116,105,116,108,101,62,87,73,90
	db	110,101,116,60,47,116,105,116,108,101,62,60,115,116,121,108,101,62,98,111,100,121
	db	123,102,111,110,116,45,102,97,109,105,108,121,58,115,121,115,116,101,109,45,117,105
	db	44,115,97,110,115,45,115,101,114,105,102,59,98,97,99,107,103,114,111,117,110,100
	db	58,35,48,102,49,55,50,97,59,99,111,108,111,114,58,35,101,50,101,56,102,48,59,109
	db	97,114,103,105,110,58,48,59,112,97,100,100,105,110,103,58,49,54,112,120,125,104
	db	49,123,102,111,110,116,45,115,105,122,101,58,50,48,112,120,59,109,97,114,103,105
	db	110,58,48,125,46,115,123,99,111,108,111,114,58,35,57,52,97,51,98,56,59,102,111,110
	db	116,45,115,105,122,101,58,49,51,112,120,59,109,97,114,103,105,110,58,52,112,120
	db	32,48,32,49,54,112,120,125,46,103,123,100,105,115,112,108,97,121,58,103,114,105
	db	100,59,103,114,105,100,45,116,101,109,112,108,97,116,101,45,99,111,108,117,109,110
	db	115,58,114,101,112,101,97,116,40,97,117,116,111,45,102,105,116,44,109,105,110,109
	db	97,120,40,50,52,48,112,120,44,49,102,114,41,41,59,103,97,112,58,49,50,112,120,125
	db	46,99,123,98,97,99,107,103,114,111,117,110,100,58,35,49,101,50,57,51,98,59,98,111
	db	114,100,101,114,45,114,97,100,105,117,115,58,49,50,112,120,59,112,97,100,100,105
	db	110,103,58,49,52,112,120,125,104,50,123,102,111,110,116,45,115,105,122,101,58,49
	db	51,112,120,59,99,111,108,111,114,58,35,57,52,97,51,98,56,59,109,97,114,103,105,110
	db	58,48,32,48,32,56,112,120,125,46,114,123,100,105,115,112,108,97,121,58,102,108
	db	101,120,59,97,108,105,103,110,45,105,116,101,109,115,58,99,101,110,116,101,114,59
	db	103,97,112,58,49,48,112,120,59,109,97,114,103,105,110,58,54,112,120,32,48,59
	db	102,111,110,116,45,115,105,122,101,58,49,52,112,120,125,46,114,32,98,123,119,105
	db	100,116,104,58,51,52,112,120,125,46,98,123,102,108,101,120,58,49,59,104,101,105
	db	103,104,116,58,56,112,120,59,98,97,99,107,103,114,111,117,110,100,58,35,51,51
	db	52,49,53,53,59,98,111,114,100,101,114,45,114,97,100,105,117,115,58,52,112,120
	db	125,46,98,32,105,123,100,105,115,112,108,97,121,58,98,108,111,99,107,59,104,101
	db	105,103,104,116,58,56,112,120,59,98,111,114,100,101,114,45,114,97,100,105,117,115
	db	58,52,112,120,59,98,97,99,107,103,114,111,117,110,100,58,35,51,56,98,100,102,56,125
	db	46,112,123,112,97,100,100,105,110,103,58,50,112,120,32,49,48,112,120,59,98,111
	db	114,100,101,114,45,114,97,100,105,117,115,58,49,48,112,120,59,102,111,110,116,45
	db	115,105,122,101,58,49,50,112,120,59,98,97,99,107,103,114,111,117,110,100,58,35
	db	51,51,52,49,53,53,125,46,111,110,123,98,97,99,107,103,114,111,117,110,100,58,35,50
	db	50,99,53,53,101,59,99,111,108,111,114,58,35,48,53,50,101,49,54,125,97,123,109,97
	db	114,103,105,110,45,108,101,102,116,58,97,117,116,111,59,99,111,108,111,114,58,35
	db	51,56,98,100,102,56,59,116,101,120,116,45,100,101,99,111,114,97,116,105,111,110
	db	58,110,111,110,101,59,102,111,110,116,45,115,105,122,101,58,49,50,112,120,59,98
	db	111,114,100,101,114,58,49,112,120,32,115,111,108,105,100,59,98,111,114,100,101,114
	db	45,114,97,100,105,117,115,58,56,112,120,59,112,97,100,100,105,110,103,58,50,112
	db	120,32,49,48,112,120,125,46,97,98,123,98,97,99,107,103,114,111,117,110,100,58
	db	35,100,99,50,54,50,54,59,99,111,108,111,114,58,35,102,102,102,59,98,111,114,100,101
	db	114,45,99,111,108,111,114,58,35,100,99,50,54,50,54,125,46,97,98,46,111,110,123,98
	db	97,99,107,103,114,111,117,110,100,58,35,49,54,97,51,52,97,59,98,111,114,100,101,114
	db	45,99,111,108,111,114,58,35,49,54,97,51,52,97,125,60,47,115,116,121,108,101,62,60
	db	47,104,101,97,100,62,60,98,111,100,121,62,60,104,49,62,71,67,66,65,83,73,67,32
	db	87,73,90,110,101,116,32,87,101,98,32,83,101,114,118,101,114,60,47,104,49,62,60,100
	db	105,118,32,105,100,61,34,109,34,62,60,47,100,105,118,62,60,115,99,114,105,112
	db	116,62,118,97,114,32,65,78,50,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,65
	db	78,51,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,69,81,95,71,67,66,95
	db	66,89,84,69,61,0,59,118,97,114,32,80,79,82,84,66,95,71,67,66,95,66,89,84,69,61
	db	0,59,118,97,114,32,80,79,82,84,68,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,84,83,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,84,89,95,71,67,66,95
	db	66,89,84,69,61,0,59,118,97,114,32,84,77,79,95,71,67,66,95,66,89,84,69,61,0,59
	db	118,97,114,32,84,68,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,84,72,95,71
	db	67,66,95,66,89,84,69,61,0,59,118,97,114,32,84,77,73,95,71,67,66,95,66,89,84,69
	db	61,0,59,118,97,114,32,84,83,69,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32
	db	82,48,49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,50,95,71,67,66
	db	95,66,89,84,69,61,0,59,118,97,114,32,82,48,51,95,71,67,66,95,66,89,84,69,61,0
	db	59,118,97,114,32,82,48,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48
	db	53,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,54,95,71,67,66,95,66
	db	89,84,69,61,0,59,118,97,114,32,82,48,55,95,71,67,66,95,66,89,84,69,61,0,59,118
	db	97,114,32,82,48,56,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,57,95
	db	71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,49,48,95,71,67,66,95,66,89,84
	db	69,61,0,59,118,97,114,32,82,49,49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,82,49,50,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,77,81,95,71,67,66
	db	95,66,89,84,69,61,0,59,118,97,114,32,82,61,39,39,59,102,117,110,99,116,105,111
	db	110,32,65,40,108,44,118,41,123,114,101,116,117,114,110,32,39,60,100,105,118,32
	db	99,108,97,115,115,61,34,114,34,62,60,98,62,39,43,108,43,39,60,47,98,62,60,115
	db	112,97,110,32,99,108,97,115,115,61,34,98,34,62,60,105,32,115,116,121,108,101,61,34
	db	119,105,100,116,104,58,39,43,77,97,116,104,46,114,111,117,110,100,40,118,47,50
	db	46,53,53,41,43,39,37,34,62,60,47,105,62,60,47,115,112,97,110,62,39,43,40,34,48,48
	db	34,43,118,41,46,115,108,105,99,101,40,45,51,41,43,39,60,47,100,105,118,62,39,59
	db	125,102,117,110,99,116,105,111,110,32,68,40,112,44,118,44,116,41,123,118,97,114
	db	32,104,61,39,39,44,105,59,102,111,114,40,105,61,48,59,105,60,56,59,105,43,43,41
	db	104,43,61,39,60,100,105,118,32,99,108,97,115,115,61,34,114,34,62,60,98,62,39,43
	db	112,43,105,43,39,60,47,98,62,60,115,112,97,110,32,99,108,97,115,115,61,34,112,39
	db	43,40,40,118,62,62,105,41,38,49,63,39,32,111,110,34,62,79,78,39,58,39,34,62,79,70
	db	70,39,41,43,39,60,47,115,112,97,110,62,39,43,40,116,63,39,60,97,32,104,114,101
	db	102,61,34,47,116,39,43,105,43,39,34,62,84,111,103,103,108,101,60,47,97,62,39,58
	db	39,39,41,43,39,60,47,100,105,118,62,39,59,114,101,116,117,114,110,32,104,59,125,102
	db	117,110,99,116,105,111,110,32,78,40,99,41,123,82,61,39,80,73,67,39,43,83,116,114
	db	105,110,103,46,102,114,111,109,67,104,97,114,67,111,100,101,46,97,112,112,108,121
	db	40,110,117,108,108,44,99,41,46,116,114,105,109,40,41,59,125

;********************************************************************************

PAGEHOME1_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGEHOME1_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGEHOME1_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGEHOME1_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGEHOME1_H
	db	7

;********************************************************************************

PAGEHOME2
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	40
	movwf	SysWORDTempB,ACCESS
	movlw	6
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGEHOME2
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGEHOME2
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGEHOME2
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGEHOME2
	db	39,102,117,110,99,116,105,111,110,32,90,40,110,41,123,114,101,116,117,114,110,32
	db	40,39,48,39,43,110,41,46,115,108,105,99,101,40,45,50,41,59,125,102,117,110,99,116
	db	105,111,110,32,84,40,115,116,44,121,44,109,111,44,100,44,104,44,109,105,44,115
	db	41,123,105,102,40,115,116,60,49,41,114,101,116,117,114,110,32,39,39,59,105,102
	db	40,115,116,60,50,41,114,101,116,117,114,110,32,39,32,38,109,105,100,100,111,116
	db	59,32,119,97,105,116,105,110,103,32,102,111,114,32,116,104,101,32,116,105,109,101
	db	32,115,101,114,118,101,114,39,59,114,101,116,117,114,110,32,39,32,38,109,105,100
	db	100,111,116,59,32,39,43,40,50,48,48,48,43,121,41,43,39,45,39,43,90,40,109,111
	db	41,43,39,45,39,43,90,40,100,41,43,39,32,39,43,90,40,104,41,43,39,58,39,43,90,40
	db	109,105,41,43,39,58,39,43,90,40,115,41,43,39,32,85,84,67,39,59,125,102,117,110
	db	99,116,105,111,110,32,83,40,97,50,44,97,51,44,113,44,112,98,44,112,100,44,116,109
	db	41,123,100,111,99,117,109,101,110,116,46,103,101,116,69,108,101,109,101,110,116,66
	db	121,73,100,40,39,109,39,41,46,105,110,110,101,114,72,84,77,76,61,39,60,100,105,118
	db	32,99,108,97,115,115,61,34,115,34,62,39,43,82,43,39,32,38,109,105,100,100,111,116
	db	59,32,114,101,113,117,101,115,116,32,39,43,113,43,116,109,43,39,60,100,105,118
	db	32,115,116,121,108,101,61,34,109,97,114,103,105,110,45,116,111,112,58,56,112,120
	db	34,62,60,97,32,104,114,101,102,61,34,47,99,34,62,67,111,110,102,105,103,60,47,97
	db	62,32,60,97,32,104,114,101,102,61,34,47,115,34,62,83,111,108,117,116,105,111
	db	110,60,47,97,62,32,60,97,32,104,114,101,102,61,34,35,34,32,105,100,61,34,97,117
	db	34,32,99,108,97,115,115,61,34,39,43,40,65,85,63,39,97,98,32,111,110,39,58,39,97,98
	db	39,41,43,39,34,32,111,110,99,108,105,99,107,61,34,88,40,41,59,114,101,116,117,114
	db	110,32,102,97,108,115,101,34,62,65,117,116,111,32,85,112,100,97,116,101,32,40
	db	50,32,115,41,60,47,97,62,32,60,97,32,104,114,101,102,61,34,35,34,32,105,100,61
	db	34,117,112,34,39,43,40,65,85,63,39,32,104,105,100,100,101,110,39,58,39,39,41,43
	db	39,32,111,110,99,108,105,99,107,61,34,71,40,48,41,59,114,101,116,117,114,110,32,102
	db	97,108,115,101,34,62,85,112,100,97,116,101,60,47,97,62,60,47,100,105,118,62,60,47
	db	100,105,118,62,60,100,105,118,32,99,108,97,115,115,61,34,103,34,62,60,100,105
	db	118,32,99,108,97,115,115,61,34,99,34,62,60,104,50,62,65,68,67,60,47,104,50,62
	db	39,43,65,40,39,65,78,50,39,44,97,50,41,43,65,40,39,65,78,51,39,44,97,51,41,43
	db	39,60,47,100,105,118,62,60,100,105,118,32,99,108,97,115,115,61,34,99,34,62,60,104
	db	50,62,80,79,82,84,66,60,47,104,50,62,39,43,68,40,39,82,66,39,44,112,98,44,48,41
	db	43,39,60,47,100,105,118,62,60,100,105,118,32,99,108,97,115,115,61,34,99,34,62,60
	db	104,50,62,80,79,82,84,68,60,47,104,50,62,39,43,68,40,39,82,68,39,44,112,100,44,49
	db	41,43,39,60,47,100,105,118,62,60,47,100,105,118,62,39,59,125,118,97,114,32,65,85
	db	61,48,44,82,85,61,48,59,102,117,110,99,116,105,111,110,32,81,40,109,41,123,116,114
	db	121,123,109,61,108,111,99,97,108,83,116,111,114,97,103,101,46,97,117,124,124,109
	db	125,99,97,116,99,104,40,101,41,123,125,105,102,40,109,62,48,41,123,65,85,61,49,59
	db	82,85,61,49,59,115,101,116,84,105,109,101,111,117,116,40,71,44,50,48,48,48,44,49
	db	41,59,125,125,81,40,77,81,95,71,67,66,95,66,89,84,69,41,59,78,40,91,82,48,49,95
	db	71,67,66,95,66,89,84,69,44,82,48,50,95,71,67,66,95,66,89,84,69,44,82,48,51,95
	db	71,67,66,95,66,89,84,69,44,82,48,52,95,71,67,66,95,66,89,84,69,44,82,48,53,95
	db	71,67,66,95,66,89,84,69,44,82,48,54,95,71,67,66,95,66,89,84,69,44,82,48,55,95
	db	71,67,66,95,66,89,84,69,44,82,48,56,95,71,67,66,95,66,89,84,69,44,82,48,57,95
	db	71,67,66,95,66,89,84,69,44,82,49,48,95,71,67,66,95,66,89,84,69,44,82,49,49,95
	db	71,67,66,95,66,89,84,69,44,82,49,50,95,71,67,66,95,66,89,84,69,93,41,59,83,40
	db	65,78,50,95,71,67,66,95,66,89,84,69,44,65,78,51,95,71,67,66,95,66,89,84,69,44
	db	82,69,81,95,71,67,66,95,66,89,84,69,44,80,79,82,84,66,95,71,67,66,95,66,89,84
	db	69,44,80,79,82,84,68,95,71,67,66,95,66,89,84,69,44,84,40,84,83,95,71,67,66,95
	db	66,89,84,69,44,84,89,95,71,67,66,95,66,89,84,69,44,84,77,79,95,71,67,66,95,66
	db	89,84,69,44,84,68,95,71,67,66,95,66,89,84,69,44,84,72,95,71,67,66,95,66,89,84
	db	69,44,84,77,73,95,71,67,66,95,66,89,84,69,44,84,83,69,95,71,67,66,95,66,89,84
	db	69,41,41,59,102,117,110,99,116,105,111,110,32,71,40,97,41,123,105,102,40,97,38,38
	db	33,65,85,41,123,82,85,61,48,59,114,101,116,117,114,110,59,125,102,101,116,99
	db	104,40,39,47,118,39,41,46,116,104,101,110,40,114,61,62,114,46,106,115,111,110
	db	40,41,41,46,116,104,101,110,40,106,61,62,123,83,40,106,46,97,44,106,46,98,44,106
	db	46,113,44,106,46,112,44,106,46,100,44,84,40,106,46,116,44,106,46,89,44,106,46,77
	db	44,106,46,68,44,106,46,104,44,106,46,109,44,106,46,115,41,41,59,105,102,40,97,41
	db	115,101,116,84,105,109,101,111,117,116,40,71,44,50,48,48,48,44,49,41,59,125,41,46
	db	99,97,116,99,104,40,40,41,61,62,115,101,116,84,105,109,101,111,117,116,40,71,44,53
	db	48,48,44,97,41,41,59,125,102,117,110,99,116,105,111,110,32,88,40,41,123,65,85,61
	db	33,65,85,59,97,117,46,99,108,97,115,115,78,97,109,101,61,65,85,63,39,97,98,32
	db	111,110,39,58,39,97,98,39,59,117,112,46,104,105,100,100,101,110,61,65,85,59,116,114
	db	121,123,108,111,99,97,108,83,116,111,114,97,103,101,46,97,117,61,65,85,63,49,58,48
	db	125,99,97,116,99,104,40,101,41,123,125,105,102,40,65,85,38,38,33,82,85,41,123,82
	db	85,61,49,59,71,40,49,41,59,125,125,60,47,115,99,114,105,112,116,62,60,47,98,111
	db	100,121,62,60,47,104,116,109,108,62

;********************************************************************************

PAGEHOME2_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGEHOME2_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGEHOME2_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGEHOME2_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGEHOME2_H
	db	6

;********************************************************************************

PAGESOLUTION1
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	228
	movwf	SysWORDTempB,ACCESS
	movlw	7
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGESOLUTION1
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGESOLUTION1
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGESOLUTION1
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGESOLUTION1
	db	227,60,33,68,79,67,84,89,80,69,32,104,116,109,108,62,60,104,116,109,108,62,60,104
	db	101,97,100,62,60,109,101,116,97,32,110,97,109,101,61,34,118,105,101,119,112,111
	db	114,116,34,32,99,111,110,116,101,110,116,61,34,119,105,100,116,104,61,100,101,118
	db	105,99,101,45,119,105,100,116,104,44,105,110,105,116,105,97,108,45,115,99,97,108
	db	101,61,49,34,62,60,108,105,110,107,32,114,101,108,61,34,105,99,111,110,34,32
	db	104,114,101,102,61,34,100,97,116,97,58,44,34,62,60,116,105,116,108,101,62,87,73,90
	db	110,101,116,32,115,111,108,117,116,105,111,110,60,47,116,105,116,108,101,62,60,115
	db	116,121,108,101,62,98,111,100,121,123,102,111,110,116,45,102,97,109,105,108,121,58
	db	115,121,115,116,101,109,45,117,105,44,115,97,110,115,45,115,101,114,105,102,59,98
	db	97,99,107,103,114,111,117,110,100,58,35,48,102,49,55,50,97,59,99,111,108,111
	db	114,58,35,101,50,101,56,102,48,59,109,97,114,103,105,110,58,48,59,112,97,100
	db	100,105,110,103,58,49,54,112,120,125,104,49,123,102,111,110,116,45,115,105,122,101
	db	58,50,48,112,120,59,109,97,114,103,105,110,58,48,125,104,50,123,102,111,110,116
	db	45,115,105,122,101,58,49,51,112,120,59,99,111,108,111,114,58,35,57,52,97,51,98,56
	db	59,109,97,114,103,105,110,58,48,32,48,32,56,112,120,125,46,115,123,99,111,108
	db	111,114,58,35,57,52,97,51,98,56,59,102,111,110,116,45,115,105,122,101,58,49,51,112
	db	120,59,109,97,114,103,105,110,58,52,112,120,32,48,32,49,54,112,120,125,46,103
	db	123,100,105,115,112,108,97,121,58,103,114,105,100,59,103,114,105,100,45,116,101,109
	db	112,108,97,116,101,45,99,111,108,117,109,110,115,58,114,101,112,101,97,116,40,97
	db	117,116,111,45,102,105,116,44,109,105,110,109,97,120,40,51,48,48,112,120,44,49
	db	102,114,41,41,59,103,97,112,58,49,50,112,120,125,46,99,123,98,97,99,107,103,114,111
	db	117,110,100,58,35,49,101,50,57,51,98,59,98,111,114,100,101,114,45,114,97,100
	db	105,117,115,58,49,50,112,120,59,112,97,100,100,105,110,103,58,49,52,112,120,125
	db	46,114,123,100,105,115,112,108,97,121,58,102,108,101,120,59,97,108,105,103,110,45
	db	105,116,101,109,115,58,99,101,110,116,101,114,59,103,97,112,58,49,48,112,120,59
	db	109,97,114,103,105,110,58,54,112,120,32,48,59,102,111,110,116,45,115,105,122,101
	db	58,49,52,112,120,125,46,114,32,98,123,119,105,100,116,104,58,57,48,112,120,125
	db	46,118,123,109,97,114,103,105,110,45,108,101,102,116,58,97,117,116,111,125,97,123
	db	99,111,108,111,114,58,35,51,56,98,100,102,56,59,116,101,120,116,45,100,101,99
	db	111,114,97,116,105,111,110,58,110,111,110,101,59,102,111,110,116,45,115,105,122,101
	db	58,49,50,112,120,59,98,111,114,100,101,114,58,49,112,120,32,115,111,108,105,100
	db	59,98,111,114,100,101,114,45,114,97,100,105,117,115,58,56,112,120,59,112,97,100
	db	100,105,110,103,58,50,112,120,32,49,48,112,120,125,60,47,115,116,121,108,101,62
	db	60,47,104,101,97,100,62,60,98,111,100,121,62,60,104,49,62,83,111,108,117,116
	db	105,111,110,60,47,104,49,62,60,100,105,118,32,99,108,97,115,115,61,34,115,34,62,84
	db	104,101,32,112,114,111,103,114,97,109,32,105,110,32,116,104,101,32,80,73,67,32
	db	38,109,105,100,100,111,116,59,32,60,97,32,104,114,101,102,61,34,47,34,62,68,97,115
	db	104,98,111,97,114,100,60,47,97,62,32,60,97,32,104,114,101,102,61,34,47,99,34,62
	db	67,111,110,102,105,103,117,114,97,116,105,111,110,60,47,97,62,60,47,100,105,118
	db	62,60,100,105,118,32,99,108,97,115,115,61,34,103,34,62,60,100,105,118,32,99,108,97
	db	115,115,61,34,99,34,62,60,104,50,62,70,73,82,77,87,65,82,69,60,47,104,50,62,60,100
	db	105,118,32,105,100,61,34,102,119,34,62,60,47,100,105,118,62,60,47,100,105,118
	db	62,60,100,105,118,32,99,108,97,115,115,61,34,99,34,32,105,100,61,34,116,99,34,62
	db	60,104,50,62,84,73,77,69,60,47,104,50,62,60,100,105,118,32,105,100,61,34,116,109
	db	34,62,60,47,100,105,118,62,60,47,100,105,118,62,60,47,100,105,118,62,60,115,99,114
	db	105,112,116,62,118,97,114,32,78,48,49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,78,48,50,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,48,51,95,71,67
	db	66,95,66,89,84,69,61,0,59,118,97,114,32,78,48,52,95,71,67,66,95,66,89,84,69,61
	db	0,59,118,97,114,32,78,48,53,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78
	db	48,54,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,48,55,95,71,67,66,95
	db	66,89,84,69,61,0,59,118,97,114,32,78,48,56,95,71,67,66,95,66,89,84,69,61,0,59
	db	118,97,114,32,78,48,57,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,49,48
	db	95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,49,49,95,71,67,66,95,66,89
	db	84,69,61,0,59,118,97,114,32,78,49,50,95,71,67,66,95,66,89,84,69,61,0,59,118,97
	db	114,32,78,49,51,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,49,52,95,71
	db	67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,49,53,95,71,67,66,95,66,89,84,69
	db	61,0,59,118,97,114,32,78,49,54,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32
	db	78,49,55,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,49,56,95,71,67,66
	db	95,66,89,84,69,61,0,59,118,97,114,32,78,49,57,95,71,67,66,95,66,89,84,69,61,0
	db	59,118,97,114,32,78,50,48,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,50
	db	49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,78,50,50,95,71,67,66,95,66
	db	89,84,69,61,0,59,118,97,114,32,78,50,51,95,71,67,66,95,66,89,84,69,61,0,59,118
	db	97,114,32,78,50,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,66,89,95,71
	db	67,66,95,66,89,84,69,61,0,59,118,97,114,32,66,77,95,71,67,66,95,66,89,84,69,61
	db	0,59,118,97,114,32,66,68,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,66,72
	db	95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,66,77,73,95,71,67,66,95,66,89
	db	84,69,61,0,59,118,97,114,32,66,83,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,66,78,72,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,66,78,76,95,71,67
	db	66,95,66,89,84,69,61,0,59,118,97,114,32,84,83,95,71,67,66,95,66,89,84,69,61,0
	db	59,118,97,114,32,84,89,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,84,77,79
	db	95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,84,68,95,71,67,66,95,66,89,84
	db	69,61,0,59,118,97,114,32,84,72,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32
	db	84,77,73,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,84,83,69,95,71,67,66
	db	95,66,89,84,69,61,0,59,118,97,114,32,83,86,49,95,71,67,66,95,66,89,84,69,61,0
	db	59,118,97,114,32,83,86,50,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,83,86
	db	51,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,83,86,52,95,71,67,66,95,66
	db	89,84,69,61,0,59,118,97,114,32,83,84,82,95,71,67,66,95,66,89,84,69,61,0,59,118
	db	97,114,32,82,48,49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,50,95
	db	71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,51,95,71,67,66,95,66,89,84
	db	69,61,0,59,118,97,114,32,82,48,52,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114
	db	32,82,48,53,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,54,95,71,67
	db	66,95,66,89,84,69,61,0,59,118,97,114,32,82,48,55,95,71,67,66,95,66,89,84,69,61
	db	0,59,118,97,114,32,82,48,56,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82
	db	48,57,95,71,67,66,95,66,89,84,69,61,0,59

;********************************************************************************

PAGESOLUTION1_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGESOLUTION1_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGESOLUTION1_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGESOLUTION1_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGESOLUTION1_H
	db	7

;********************************************************************************

PAGESOLUTION2
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	221
	movwf	SysWORDTempB,ACCESS
	movlw	7
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGESOLUTION2
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGESOLUTION2
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGESOLUTION2
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGESOLUTION2
	db	220,118,97,114,32,82,49,48,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,49
	db	49,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,82,49,50,95,71,67,66,95,66
	db	89,84,69,61,0,59,118,97,114,32,77,72,90,95,71,67,66,95,66,89,84,69,61,0,59,118
	db	97,114,32,86,68,68,95,71,67,66,95,66,89,84,69,61,0,59,118,97,114,32,83,80,73,95
	db	71,67,66,95,66,89,84,69,61,0,59,102,117,110,99,116,105,111,110,32,84,40,99,111
	db	100,101,115,41,32,123,32,32,114,101,116,117,114,110,32,83,116,114,105,110,103,46
	db	102,114,111,109,67,104,97,114,67,111,100,101,46,97,112,112,108,121,40,110,117,108
	db	108,44,32,99,111,100,101,115,41,46,116,114,105,109,40,41,59,125,102,117,110,99
	db	116,105,111,110,32,90,40,110,41,32,123,32,32,114,101,116,117,114,110,32,40,39
	db	48,39,32,43,32,110,41,46,115,108,105,99,101,40,45,50,41,59,125,102,117,110,99,116
	db	105,111,110,32,115,116,97,109,112,40,121,44,32,109,111,44,32,100,44,32,104,44
	db	32,109,105,44,32,115,41,32,123,32,32,114,101,116,117,114,110,32,40,50,48,48,48,32
	db	43,32,121,41,32,43,32,39,45,39,32,43,32,90,40,109,111,41,32,43,32,39,45,39,32,43
	db	32,90,40,100,41,32,43,32,39,32,39,32,43,32,90,40,104,41,32,43,32,39,58,39,32,43
	db	32,90,40,109,105,41,32,43,32,39,58,39,32,43,32,90,40,115,41,59,125,102,117,110
	db	99,116,105,111,110,32,119,104,101,110,40,115,116,44,32,121,44,32,109,111,44,32
	db	100,44,32,104,44,32,109,105,44,32,115,41,32,123,32,32,105,102,32,40,115,116,32,60
	db	32,50,41,32,114,101,116,117,114,110,32,39,119,97,105,116,105,110,103,32,102,111
	db	114,32,116,104,101,32,116,105,109,101,32,115,101,114,118,101,114,39,59,32,32,114
	db	101,116,117,114,110,32,115,116,97,109,112,40,121,44,32,109,111,44,32,100,44,32
	db	104,44,32,109,105,44,32,115,41,32,43,32,39,32,85,84,67,39,59,125,102,117,110,99
	db	116,105,111,110,32,105,110,102,111,40,110,97,109,101,44,32,118,97,108,117,101,41
	db	32,123,32,32,114,101,116,117,114,110,32,39,60,100,105,118,32,99,108,97,115,115
	db	61,34,114,34,62,60,98,62,39,32,43,32,110,97,109,101,32,43,32,39,60,47,98,62,60,115
	db	112,97,110,32,99,108,97,115,115,61,34,118,34,62,39,32,43,32,118,97,108,117,101,32
	db	43,32,39,60,47,115,112,97,110,62,60,47,100,105,118,62,39,59,125,102,117,110,99,116
	db	105,111,110,32,105,112,40,97,44,32,98,44,32,99,44,32,100,41,32,123,32,32,114,101
	db	116,117,114,110,32,97,32,43,32,39,46,39,32,43,32,98,32,43,32,39,46,39,32,43,32,99
	db	32,43,32,39,46,39,32,43,32,100,59,125,102,117,110,99,116,105,111,110,32,116,105,109
	db	101,99,97,114,100,40,115,116,41,32,123,32,32,100,111,99,117,109,101,110,116,46
	db	103,101,116,69,108,101,109,101,110,116,66,121,73,100,40,39,116,99,39,41,46,104
	db	105,100,100,101,110,32,61,32,33,115,116,59,125,100,111,99,117,109,101,110,116,46
	db	103,101,116,69,108,101,109,101,110,116,66,121,73,100,40,39,102,119,39,41,46,105
	db	110,110,101,114,72,84,77,76,32,61,32,32,105,110,102,111,40,39,70,105,114,109
	db	119,97,114,101,39,44,32,84,40,91,78,48,49,95,71,67,66,95,66,89,84,69,44,32,78,48
	db	50,95,71,67,66,95,66,89,84,69,44,32,78,48,51,95,71,67,66,95,66,89,84,69,44,32
	db	78,48,52,95,71,67,66,95,66,89,84,69,44,32,78,48,53,95,71,67,66,95,66,89,84,69
	db	44,32,78,48,54,95,71,67,66,95,66,89,84,69,44,32,78,48,55,95,71,67,66,95,66,89
	db	84,69,44,32,78,48,56,95,71,67,66,95,66,89,84,69,44,32,78,48,57,95,71,67,66,95
	db	66,89,84,69,44,32,78,49,48,95,71,67,66,95,66,89,84,69,44,32,78,49,49,95,71,67
	db	66,95,66,89,84,69,44,32,78,49,50,95,71,67,66,95,66,89,84,69,44,32,78,49,51,95
	db	71,67,66,95,66,89,84,69,44,32,78,49,52,95,71,67,66,95,66,89,84,69,44,32,78,49
	db	53,95,71,67,66,95,66,89,84,69,44,32,78,49,54,95,71,67,66,95,66,89,84,69,44,32
	db	78,49,55,95,71,67,66,95,66,89,84,69,44,32,78,49,56,95,71,67,66,95,66,89,84,69
	db	44,32,78,49,57,95,71,67,66,95,66,89,84,69,44,32,78,50,48,95,71,67,66,95,66,89
	db	84,69,44,32,78,50,49,95,71,67,66,95,66,89,84,69,44,32,78,50,50,95,71,67,66,95
	db	66,89,84,69,44,32,78,50,51,95,71,67,66,95,66,89,84,69,44,32,78,50,52,95,71,67
	db	66,95,66,89,84,69,93,41,41,32,43,32,32,105,110,102,111,40,39,66,117,105,108,116
	db	39,44,32,115,116,97,109,112,40,66,89,95,71,67,66,95,66,89,84,69,44,32,66,77,95,71
	db	67,66,95,66,89,84,69,44,32,66,68,95,71,67,66,95,66,89,84,69,44,32,66,72,95,71
	db	67,66,95,66,89,84,69,44,32,66,77,73,95,71,67,66,95,66,89,84,69,44,32,66,83,95
	db	71,67,66,95,66,89,84,69,41,41,32,43,32,32,105,110,102,111,40,39,66,117,105,108
	db	100,39,44,32,66,78,72,95,71,67,66,95,66,89,84,69,32,42,32,50,53,54,32,43,32,66
	db	78,76,95,71,67,66,95,66,89,84,69,41,32,43,32,32,105,110,102,111,40,39,82,105
	db	103,39,44,32,39,80,73,67,39,32,43,32,84,40,91,82,48,49,95,71,67,66,95,66,89,84
	db	69,44,32,82,48,50,95,71,67,66,95,66,89,84,69,44,32,82,48,51,95,71,67,66,95,66
	db	89,84,69,44,32,82,48,52,95,71,67,66,95,66,89,84,69,44,32,82,48,53,95,71,67,66
	db	95,66,89,84,69,44,32,82,48,54,95,71,67,66,95,66,89,84,69,44,32,82,48,55,95,71
	db	67,66,95,66,89,84,69,44,32,82,48,56,95,71,67,66,95,66,89,84,69,44,32,82,48,57
	db	95,71,67,66,95,66,89,84,69,44,32,82,49,48,95,71,67,66,95,66,89,84,69,44,32,82
	db	49,49,95,71,67,66,95,66,89,84,69,44,32,82,49,50,95,71,67,66,95,66,89,84,69,93
	db	41,32,43,32,39,44,32,39,32,43,32,77,72,90,95,71,67,66,95,66,89,84,69,32,43,32
	db	39,32,77,72,122,44,32,39,32,43,32,40,86,68,68,95,71,67,66,95,66,89,84,69,32,47
	db	32,49,48,41,46,116,111,70,105,120,101,100,40,49,41,32,43,32,39,32,86,39,41,32
	db	43,32,32,105,110,102,111,40,39,83,80,73,39,44,32,40,83,80,73,95,71,67,66,95,66,89
	db	84,69,32,47,32,49,48,41,46,116,111,70,105,120,101,100,40,49,41,32,43,32,39,32
	db	77,72,122,39,41,59,100,111,99,117,109,101,110,116,46,103,101,116,69,108,101,109
	db	101,110,116,66,121,73,100,40,39,116,109,39,41,46,105,110,110,101,114,72,84,77
	db	76,32,61,32,32,105,110,102,111,40,39,84,105,109,101,39,44,32,119,104,101,110,40,84
	db	83,95,71,67,66,95,66,89,84,69,44,32,84,89,95,71,67,66,95,66,89,84,69,44,32,84
	db	77,79,95,71,67,66,95,66,89,84,69,44,32,84,68,95,71,67,66,95,66,89,84,69,44,32
	db	84,72,95,71,67,66,95,66,89,84,69,44,32,84,77,73,95,71,67,66,95,66,89,84,69,44
	db	32,84,83,69,95,71,67,66,95,66,89,84,69,41,41,32,43,32,32,105,110,102,111,40,39,84
	db	105,109,101,32,115,101,114,118,101,114,39,44,32,105,112,40,83,86,49,95,71,67,66,95
	db	66,89,84,69,44,32,83,86,50,95,71,67,66,95,66,89,84,69,44,32,83,86,51,95,71,67
	db	66,95,66,89,84,69,44,32,83,86,52,95,71,67,66,95,66,89,84,69,41,41,32,43,32,105
	db	110,102,111,40,39,83,116,114,97,116,117,109,39,44,32,83,84,82,95,71,67,66,95,66
	db	89,84,69,41,59,116,105,109,101,99,97,114,100,40,84,83,95,71,67,66,95,66,89,84
	db	69,41,59,102,117,110,99,116,105,111,110,32,114,101,108,111,97,100,40,41,32,123
	db	32,32,102,101,116,99,104,40,39,47,115,39,41,46,116,104,101,110,40,102,117,110
	db	99,116,105,111,110,32,40,114,41,32,123,32,114,101,116,117,114,110,32,114,46,116
	db	101,120,116,40,41,59,32,125,41,46,116,104,101,110,40,102,117,110,99,116,105,111
	db	110,32,40,116,41,32,123

;********************************************************************************

PAGESOLUTION2_H
	movff	SYSSTRINGA,SysWORDTempA
	movff	SYSSTRINGA_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGESOLUTION2_H
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGESOLUTION2_H
	addwfc	SysStringA_H, W,ACCESS
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGESOLUTION2_H
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGESOLUTION2_H
	db	7

;********************************************************************************

PAGESOLUTION3
	movlw	182
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGESOLUTION3
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGESOLUTION3
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGESOLUTION3
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGESOLUTION3
	db	181,32,32,32,32,100,111,99,117,109,101,110,116,46,111,112,101,110,40,41,59,32
	db	100,111,99,117,109,101,110,116,46,119,114,105,116,101,40,116,41,59,32,100,111,99
	db	117,109,101,110,116,46,99,108,111,115,101,40,41,59,32,32,125,41,46,99,97,116,99,104
	db	40,102,117,110,99,116,105,111,110,32,40,41,32,123,32,115,101,116,84,105,109,101
	db	111,117,116,40,114,101,108,111,97,100,44,32,53,48,48,41,59,32,125,41,59,125,115,101
	db	116,84,105,109,101,111,117,116,40,114,101,108,111,97,100,44,32,49,48,48,48,48
	db	32,45,32,68,97,116,101,46,110,111,119,40,41,32,37,32,49,48,48,48,48,41,59,60,47,115
	db	99,114,105,112,116,62,60,47,98,111,100,121,62,60,47,104,116,109,108,62

;********************************************************************************

PAGEVALUES
	movlw	74
	cpfslt	SysStringA,ACCESS
	retlw	0
	movf	SysStringA, W,ACCESS
	addlw	low TABLEPAGEVALUES
	movwf	TBLPTRL,ACCESS
	movlw	high TABLEPAGEVALUES
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRH,ACCESS
	movlw	upper TABLEPAGEVALUES
	btfsc	STATUS, C,ACCESS
	addlw	1
	movwf	TBLPTRU,ACCESS
	tblrd*
	movf	TABLAT, W,ACCESS
	return
TABLEPAGEVALUES
	db	73,123,34,97,34,58,0,44,34,98,34,58,0,44,34,113,34,58,0,44,34,112,34,58,0,44,34,100
	db	34,58,0,44,34,116,34,58,0,44,34,89,34,58,0,44,34,77,34,58,0,44,34,68,34,58,0,44
	db	34,104,34,58,0,44,34,109,34,58,0,44,34,115,34,58,0,125

;********************************************************************************

;Source: hardwareconfig.h (80)
PPSINIT
;U1RXPPS = 0x17          // RC7 is UART1 RX
	movlw	23
	banksel	U1RXPPS
	movwf	U1RXPPS,BANKED
;RC6PPS = 0x20           // RC6 is UART1 TX
	movlw	32
	movwf	RC6PPS,BANKED
;RC5PPS = 0x20           // RC5 is UART1 TX (user's terminal)
	movlw	32
	movwf	RC5PPS,BANKED
;SPI1SCKPPS = 0x09       // RB1 is SPI1 SCK in
	movlw	9
	movwf	SPI1SCKPPS,BANKED
;RB1PPS = 0x31           // RB1 is SPI1 SCK out
	movlw	49
	movwf	RB1PPS,BANKED
;SPI1SDIPPS = 0x08       // RB0 is SPI1 SDI
	movlw	8
	movwf	SPI1SDIPPS,BANKED
;RB3PPS = 0x32           // RB3 is SPI1 SDO
	movlw	50
	movwf	RB3PPS,BANKED
;Dir PORTD Out
	clrf	TRISD,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (370)
PRINTHELP
;CONSOLE_Print "Keys: d h"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable47
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable47
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable47
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " p"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable48
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable48
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable48
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*2
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " i e"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable49
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable49
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable49
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*4
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " l"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable50
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable50
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable50
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*2
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " t y"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable51
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable51
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable51
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*4
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " w"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable52
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable52
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable52
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*2
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " n"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable53
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable53
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable53
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*2
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " ?"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable55
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable55
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable55
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*2
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (837)
PRINTIP
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	movff	PRIP1,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	movff	PRIP2,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	movff	PRIP3,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Number PrIP1 : CONSOLE_Print "." : CONSOLE_Number PrIP2 : CONSOLE_Print "." : CONSOLE_Number PrIP3 : CONSOLE_Print "." : CONSOLE_Number PrIP4
	movff	PRIP4,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	goto	CONSOLE_NUMBER

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (843)
PRINTMACCONST
;CONSOLE_Print hex(MY_MAC1) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC2) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC3) : CONSOLE_Print ":"
	banksel	SYSVALTEMP
	clrf	SYSVALTEMP,BANKED
	banksel	0
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC1) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC2) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC3) : CONSOLE_Print ":"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC1) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC2) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC3) : CONSOLE_Print ":"
	movlw	30
	banksel	SYSVALTEMP
	movwf	SYSVALTEMP,BANKED
	banksel	0
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC1) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC2) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC3) : CONSOLE_Print ":"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC1) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC2) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC3) : CONSOLE_Print ":"
	movlw	192
	banksel	SYSVALTEMP
	movwf	SYSVALTEMP,BANKED
	banksel	0
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC1) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC2) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC3) : CONSOLE_Print ":"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC4) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC5) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC6)
	banksel	SYSVALTEMP
	clrf	SYSVALTEMP,BANKED
	banksel	0
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC4) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC5) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC6)
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC4) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC5) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC6)
	banksel	SYSVALTEMP
	clrf	SYSVALTEMP,BANKED
	banksel	0
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC4) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC5) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC6)
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print hex(MY_MAC4) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC5) : CONSOLE_Print ":" : CONSOLE_Print hex(MY_MAC6)
	movlw	8
	banksel	SYSVALTEMP
	movwf	SYSVALTEMP,BANKED
	banksel	0
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	goto	CONSOLE_PRINT

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (778)
PRINTNETCONFIG
;CONSOLE_Print "IP " : PrintIP Net_IP1, Net_IP2, Net_IP3, Net_IP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable67
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable67
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable67
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*3
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "IP " : PrintIP Net_IP1, Net_IP2, Net_IP3, Net_IP4
	movff	NET_IP1,PRIP1
	movff	NET_IP2,PRIP2
	movff	NET_IP3,PRIP3
	movff	NET_IP4,PRIP4
	rcall	PRINTIP
;CONSOLE_Print "  mask " : PrintIP Net_Mask1, Net_Mask2, Net_Mask3, Net_Mask4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable68
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable68
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable68
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  mask " : PrintIP Net_Mask1, Net_Mask2, Net_Mask3, Net_Mask4
	movff	NET_MASK1,PRIP1
	movff	NET_MASK2,PRIP2
	movff	NET_MASK3,PRIP3
	movff	NET_MASK4,PRIP4
	rcall	PRINTIP
;CONSOLE_Print "  gateway " : PrintIP Net_Gateway1, Net_Gateway2, Net_Gateway3, Net_Gateway4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable69
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable69
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable69
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  gateway " : PrintIP Net_Gateway1, Net_Gateway2, Net_Gateway3, Net_Gateway4
	movff	NET_GATEWAY1,PRIP1
	movff	NET_GATEWAY2,PRIP2
	movff	NET_GATEWAY3,PRIP3
	movff	NET_GATEWAY4,PRIP4
	rcall	PRINTIP
;If DHCP_Bound Then
	movf	DHCP_BOUND,F,ACCESS
	btfsc	STATUS,Z,ACCESS
	bra	ELSE25_1
;CONSOLE_Print "  lease " : CONSOLE_Number DHCP_LeaseTime - DHCP_Elapsed : CONSOLE_Print " s left"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable70
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable70
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable70
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*8
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  lease " : CONSOLE_Number DHCP_LeaseTime - DHCP_Elapsed : CONSOLE_Print " s left"
	movf	DHCP_ELAPSED,W,ACCESS
	subwf	DHCP_LEASETIME,W,ACCESS
	movwf	CONVALUE,ACCESS
	movf	DHCP_ELAPSED_H,W,ACCESS
	subwfb	DHCP_LEASETIME_H,W,ACCESS
	movwf	CONVALUE_H,ACCESS
	movf	DHCP_ELAPSED_U,W,ACCESS
	subwfb	DHCP_LEASETIME_U,W,ACCESS
	movwf	CONVALUE_U,ACCESS
	movf	DHCP_ELAPSED_E,W,ACCESS
	subwfb	DHCP_LEASETIME_E,W,ACCESS
	movwf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  lease " : CONSOLE_Number DHCP_LeaseTime - DHCP_Elapsed : CONSOLE_Print " s left"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable71
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable71
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable71
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	CONSOLE_PRINT
;Else
	bra	ENDIF25
ELSE25_1
;CONSOLE_Print "  fixed"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable72
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable72
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable72
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	CONSOLE_PRINT
;End If
ENDIF25
;CONSOLE_Print "  DNS " : PrintIP DNS_ServerIP1, DNS_ServerIP2, DNS_ServerIP3, DNS_ServerIP4
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable73
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable73
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable73
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  DNS " : PrintIP DNS_ServerIP1, DNS_ServerIP2, DNS_ServerIP3, DNS_ServerIP4
	movff	DNS_SERVERIP1,PRIP1
	movff	DNS_SERVERIP2,PRIP2
	movff	DNS_SERVERIP3,PRIP3
	movff	DNS_SERVERIP4,PRIP4
	rcall	PRINTIP
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Overloaded signature: BYTE:, Source: a-d.h (2337)
FN_READAD206
;ADFM should configured to ensure LEFT justified
;SET ADFM OFF
	banksel	ADCON0
	bcf	ADCON0,ADFM0,BANKED
;for 16F1885x and possibly future others
;ADPCH = ADReadPort
	movff	ADREADPORT,ADPCH
;***************************************
;Perform conversion
;LLReadAD 1
;Macro Source: a-d.h (669)
;Configure ANSELA/B/C/D @DebugADC_H
;Select Case ADReadPort
;Case 0: Set ANSELA.0 On
SysSelect9Case1
	movf	ADREADPORT,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case2
;Case 0: Set ANSELA.0 On
	banksel	ANSELA
	bsf	ANSELA,0,BANKED
;Case 1: Set ANSELA.1 On
	bra	SysSelectEnd9
SysSelect9Case2
	decf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case3
;Case 1: Set ANSELA.1 On
	banksel	ANSELA
	bsf	ANSELA,1,BANKED
;Case 2: Set ANSELA.2 On
	bra	SysSelectEnd9
SysSelect9Case3
	movlw	2
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case4
;Case 2: Set ANSELA.2 On
	banksel	ANSELA
	bsf	ANSELA,2,BANKED
;Case 3: Set ANSELA.3 On
	bra	SysSelectEnd9
SysSelect9Case4
	movlw	3
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case5
;Case 3: Set ANSELA.3 On
	banksel	ANSELA
	bsf	ANSELA,3,BANKED
;Case 4: Set ANSELA.4 ON
	bra	SysSelectEnd9
SysSelect9Case5
	movlw	4
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case6
;Case 4: Set ANSELA.4 ON
	banksel	ANSELA
	bsf	ANSELA,4,BANKED
;Case 5: Set ANSELA.5 On
	bra	SysSelectEnd9
SysSelect9Case6
	movlw	5
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case7
;Case 5: Set ANSELA.5 On
	banksel	ANSELA
	bsf	ANSELA,5,BANKED
;Case 6: Set ANSELA.6 On
	bra	SysSelectEnd9
SysSelect9Case7
	movlw	6
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case8
;Case 6: Set ANSELA.6 On
	banksel	ANSELA
	bsf	ANSELA,6,BANKED
;Case 7: Set ANSELA.7 On
	bra	SysSelectEnd9
SysSelect9Case8
	movlw	7
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case9
;Case 7: Set ANSELA.7 On
	banksel	ANSELA
	bsf	ANSELA,7,BANKED
;Case 8: Set ANSELB.0 On
	bra	SysSelectEnd9
SysSelect9Case9
	movlw	8
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case10
;Case 8: Set ANSELB.0 On
	banksel	ANSELB
	bsf	ANSELB,0,BANKED
;Case 9: Set ANSELB.1 On
	bra	SysSelectEnd9
SysSelect9Case10
	movlw	9
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case11
;Case 9: Set ANSELB.1 On
	banksel	ANSELB
	bsf	ANSELB,1,BANKED
;Case 10: Set ANSELB.2 On
	bra	SysSelectEnd9
SysSelect9Case11
	movlw	10
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case12
;Case 10: Set ANSELB.2 On
	banksel	ANSELB
	bsf	ANSELB,2,BANKED
;Case 11: Set ANSELB.3 On
	bra	SysSelectEnd9
SysSelect9Case12
	movlw	11
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case13
;Case 11: Set ANSELB.3 On
	banksel	ANSELB
	bsf	ANSELB,3,BANKED
;Case 12: Set ANSELB.4 On
	bra	SysSelectEnd9
SysSelect9Case13
	movlw	12
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case14
;Case 12: Set ANSELB.4 On
	banksel	ANSELB
	bsf	ANSELB,4,BANKED
;Case 13: Set ANSELB.5 On
	bra	SysSelectEnd9
SysSelect9Case14
	movlw	13
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case15
;Case 13: Set ANSELB.5 On
	banksel	ANSELB
	bsf	ANSELB,5,BANKED
;Case 14: Set ANSELB.6 On
	bra	SysSelectEnd9
SysSelect9Case15
	movlw	14
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case16
;Case 14: Set ANSELB.6 On
	banksel	ANSELB
	bsf	ANSELB,6,BANKED
;Case 15: Set ANSELB.7 On
	bra	SysSelectEnd9
SysSelect9Case16
	movlw	15
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case17
;Case 15: Set ANSELB.7 On
	banksel	ANSELB
	bsf	ANSELB,7,BANKED
;Case 16: Set ANSELC.0 On
	bra	SysSelectEnd9
SysSelect9Case17
	movlw	16
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case18
;Case 16: Set ANSELC.0 On
	banksel	ANSELC
	bsf	ANSELC,0,BANKED
;Case 17: Set ANSELC.1 On
	bra	SysSelectEnd9
SysSelect9Case18
	movlw	17
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case19
;Case 17: Set ANSELC.1 On
	banksel	ANSELC
	bsf	ANSELC,1,BANKED
;Case 18: Set ANSELC.2 On
	bra	SysSelectEnd9
SysSelect9Case19
	movlw	18
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case20
;Case 18: Set ANSELC.2 On
	banksel	ANSELC
	bsf	ANSELC,2,BANKED
;Case 19: Set ANSELC.3 On
	bra	SysSelectEnd9
SysSelect9Case20
	movlw	19
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case21
;Case 19: Set ANSELC.3 On
	banksel	ANSELC
	bsf	ANSELC,3,BANKED
;Case 20: Set ANSELC.4 On
	bra	SysSelectEnd9
SysSelect9Case21
	movlw	20
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case22
;Case 20: Set ANSELC.4 On
	banksel	ANSELC
	bsf	ANSELC,4,BANKED
;Case 21: Set ANSELC.5 On
	bra	SysSelectEnd9
SysSelect9Case22
	movlw	21
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case23
;Case 21: Set ANSELC.5 On
	banksel	ANSELC
	bsf	ANSELC,5,BANKED
;Case 22: Set ANSELC.6 On
	bra	SysSelectEnd9
SysSelect9Case23
	movlw	22
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case24
;Case 22: Set ANSELC.6 On
	banksel	ANSELC
	bsf	ANSELC,6,BANKED
;Case 23: Set ANSELC.7 On
	bra	SysSelectEnd9
SysSelect9Case24
	movlw	23
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case25
;Case 23: Set ANSELC.7 On
	banksel	ANSELC
	bsf	ANSELC,7,BANKED
;Case 24: Set ANSELD.0 On
	bra	SysSelectEnd9
SysSelect9Case25
	movlw	24
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case26
;Case 24: Set ANSELD.0 On
	banksel	ANSELD
	bsf	ANSELD,0,BANKED
;Case 25: Set ANSELD.1 On
	bra	SysSelectEnd9
SysSelect9Case26
	movlw	25
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case27
;Case 25: Set ANSELD.1 On
	banksel	ANSELD
	bsf	ANSELD,1,BANKED
;Case 26: Set ANSELD.2 On
	bra	SysSelectEnd9
SysSelect9Case27
	movlw	26
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case28
;Case 26: Set ANSELD.2 On
	banksel	ANSELD
	bsf	ANSELD,2,BANKED
;Case 27: Set ANSELD.3 On
	bra	SysSelectEnd9
SysSelect9Case28
	movlw	27
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case29
;Case 27: Set ANSELD.3 On
	banksel	ANSELD
	bsf	ANSELD,3,BANKED
;Case 28: Set ANSELD.4 On
	bra	SysSelectEnd9
SysSelect9Case29
	movlw	28
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case30
;Case 28: Set ANSELD.4 On
	banksel	ANSELD
	bsf	ANSELD,4,BANKED
;Case 29: Set ANSELD.5 On
	bra	SysSelectEnd9
SysSelect9Case30
	movlw	29
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case31
;Case 29: Set ANSELD.5 On
	banksel	ANSELD
	bsf	ANSELD,5,BANKED
;Case 30: Set ANSELD.6 On
	bra	SysSelectEnd9
SysSelect9Case31
	movlw	30
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case32
;Case 30: Set ANSELD.6 On
	banksel	ANSELD
	bsf	ANSELD,6,BANKED
;Case 31: Set ANSELD.7 On
	bra	SysSelectEnd9
SysSelect9Case32
	movlw	31
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case33
;Case 31: Set ANSELD.7 On
	banksel	ANSELD
	bsf	ANSELD,7,BANKED
;Case 32: Set ANSELE.0 On
	bra	SysSelectEnd9
SysSelect9Case33
	movlw	32
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case34
;Case 32: Set ANSELE.0 On
	banksel	ANSELE
	bsf	ANSELE,0,BANKED
;Case 33: Set ANSELE.1 On
	bra	SysSelectEnd9
SysSelect9Case34
	movlw	33
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelect9Case35
;Case 33: Set ANSELE.1 On
	banksel	ANSELE
	bsf	ANSELE,1,BANKED
;Case 34: Set ANSELE.2 On
	bra	SysSelectEnd9
SysSelect9Case35
	movlw	34
	subwf	ADREADPORT,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	SysSelectEnd9
;Case 34: Set ANSELE.2 On
	banksel	ANSELE
	bsf	ANSELE,2,BANKED
;End Select  '*** ANSEL Bits should now be set ***
SysSelectEnd9
;*** ANSEL Bits are now set ***
;Set voltage reference
;ADREF = 0  'Default = 0 /Vref+ = Vdd/ Vref-  = Vss
;Configure AD clock defaults
;Set ADCS off 'Clock source = FOSC/ADCLK
	banksel	ADCON0
	bcf	ADCON0,ADCS,BANKED
;ADCLK = 1 ' default to FOSC/2
	movlw	1
	movwf	ADCLK,BANKED
;Conversion Clock Speed
;SET ADCS OFF  'ADCON0.4
	bcf	ADCON0,ADCS,BANKED
;ADCLK = 15    'FOSC/16
	movlw	15
	movwf	ADCLK,BANKED
;Configure AD clock defaults fpr older 18F that do not have ADCLK
;SET ADCS2 OFF
	bcf	ADCLK,ADCS2,BANKED
;SET ADCS1 OFF
	bcf	ADCLK,ADCS1,BANKED
;SET ADCS0 ON
	bsf	ADCLK,ADCS0,BANKED
;Result formatting
;if ADLeftadjust = 0 then
;Set ADCON.2 off     '8-bit
;Set ADFM OFF
	bcf	ADCON0,ADFM0,BANKED
;Set ADFM0 OFF
	bcf	ADCON0,ADFM0,BANKED
;End if
;Select Channel
;ADPCH = ADReadPort  'Configure AD read Channel
	movff	ADREADPORT,ADPCH
;Enable AD Operations
;SET ADON ON
	bsf	ADCON0,ADON,BANKED
;Acquisition Delay
;Wait AD_Delay
	movlw	2
	movwf	SysWaitTemp10US,ACCESS
	banksel	0
	call	Delay_10US
;Read A/D @1
;SET GO_NOT_DONE ON
	banksel	ADCON0
	bsf	ADCON0,GO_NOT_DONE,BANKED
;nop
	nop
;Wait While GO_NOT_DONE ON
SysWaitLoop3
	btfsc	ADCON0,GO_NOT_DONE,BANKED
	bra	SysWaitLoop3
;Switch off A/D
;SET ADCON0.ADON OFF
	bcf	ADCON0,ADON,BANKED
;ANSELA = 0
	banksel	ANSELA
	clrf	ANSELA,BANKED
;ANSELB = 0
	clrf	ANSELB,BANKED
;ANSELC = 0
	clrf	ANSELC,BANKED
;ANSELD = 0
	clrf	ANSELD,BANKED
;ANSELE = 0
	clrf	ANSELE,BANKED
;ReadAD = ADRESH
	movff	ADRESH,READAD
;SET ADFM OFF
	banksel	ADCON0
	bcf	ADCON0,ADFM0,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (800)
READIP
;Reads a.b.c.d from the terminal. ReadIPOk = 1 when four parts of 0 to 255 were typed.
;A Sub, not a Function: a Function may not have Out parameters (build 1666)
;Dim Part(4) As Word
;Dim PartNo, InChar As Byte
;ReadIPOk = 0
	banksel	READIPOK
	clrf	READIPOK,BANKED
;PartNo = 1
	movlw	1
	movwf	PARTNO,BANKED
;Part(1) = 0 : Part(2) = 0 : Part(3) = 0 : Part(4) = 0
	banksel	SYSPART_1
	clrf	SYSPART_1,BANKED
	clrf	SYSPART_1_H,BANKED
;Part(1) = 0 : Part(2) = 0 : Part(3) = 0 : Part(4) = 0
	clrf	SYSPART_2,BANKED
	clrf	SYSPART_2_H,BANKED
;Part(1) = 0 : Part(2) = 0 : Part(3) = 0 : Part(4) = 0
	clrf	SYSPART_3,BANKED
	clrf	SYSPART_3_H,BANKED
;Part(1) = 0 : Part(2) = 0 : Part(3) = 0 : Part(4) = 0
	clrf	SYSPART_4,BANKED
	clrf	SYSPART_4_H,BANKED
;Do
SysDoLoop_S2
;InChar = CONSOLE_Read
	banksel	0
	call	FN_CONSOLE_READ
	movff	CONSOLE_READ,INCHAR
;If InChar = 13 Or InChar = 10 Then Exit Do
	movff	INCHAR,SysBYTETempA
	movlw	13
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp2
	movff	INCHAR,SysBYTETempA
	movlw	10
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP2
	movf	SysTemp2,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp1,BANKED
	btfsc	SysTemp1,0,BANKED
;If InChar = 13 Or InChar = 10 Then Exit Do
	bra	SysDoLoop_E2
;If InChar = 13 Or InChar = 10 Then Exit Do
;If InChar = "." Then
	movlw	46
	banksel	INCHAR
	subwf	INCHAR,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE27_1
;PartNo++
	banksel	PARTNO
	incf	PARTNO,F,BANKED
;If PartNo > 4 Then Exit Sub
	movf	PARTNO,W,BANKED
	sublw	4
	btfsc	STATUS, C,ACCESS
	bra	ENDIF29
;If PartNo > 4 Then Exit Sub
	banksel	0
	return
;If PartNo > 4 Then Exit Sub
ENDIF29
;Else
	bra	ENDIF27
ELSE27_1
;If InChar < "0" Or InChar > "9" Then Exit Sub
	movff	INCHAR,SysBYTETempA
	movlw	48
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN
	movff	SysByteTempX,SysTemp2
	movff	INCHAR,SysBYTETempB
	movlw	57
	movwf	SysBYTETempA,ACCESS
	call	SYSCOMPLESSTHAN
	banksel	SYSTEMP2
	movf	SysTemp2,W,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp1,BANKED
	btfss	SysTemp1,0,BANKED
	bra	ENDIF30
;If InChar < "0" Or InChar > "9" Then Exit Sub
	banksel	0
	return
;If InChar < "0" Or InChar > "9" Then Exit Sub
ENDIF30
;Part(PartNo) = (Part(PartNo) * 10) + (InChar - 48)
	lfsr	0,PART
	banksel	PARTNO
	movf	PARTNO,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp2
	banksel	SYSARRAYTEMP2_H
	clrf	SysArrayTemp2_H,BANKED
	movff	POSTINC0,SysArrayTemp2_H
	movff	SysArrayTemp2,SysWORDTempA
	movff	SysArrayTemp2_H,SysWORDTempA_H
	movlw	10
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSMULTSUB16
	movff	SysWORDTempX,SysTemp1
	movff	SysWORDTempX_H,SysTemp1_H
	movlw	48
	banksel	INCHAR
	subwf	INCHAR,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	addwf	SysTemp1,W,BANKED
	movwf	SysArrayTemp1,BANKED
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	SysArrayTemp1_H,BANKED
	lfsr	0,PART
	banksel	PARTNO
	movf	PARTNO,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;If Part(PartNo) > 255 Then Exit Sub
	lfsr	0,PART
	movf	PARTNO,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	banksel	SYSARRAYTEMP1_H
	clrf	SysArrayTemp1_H,BANKED
	movff	POSTINC0,SysArrayTemp1_H
	movff	SysArrayTemp1,SysWORDTempB
	movff	SysArrayTemp1_H,SysWORDTempB_H
	setf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
;If Part(PartNo) > 255 Then Exit Sub
	return
;If Part(PartNo) > 255 Then Exit Sub
;End If
ENDIF27
;Loop
	bra	SysDoLoop_S2
SysDoLoop_E2
;If PartNo <> 4 Then Exit Sub
	movlw	4
	banksel	PARTNO
	subwf	PARTNO,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF28
;If PartNo <> 4 Then Exit Sub
	banksel	0
	return
;If PartNo <> 4 Then Exit Sub
ENDIF28
;ReadIP1 = Part(1) : ReadIP2 = Part(2) : ReadIP3 = Part(3) : ReadIP4 = Part(4)
	movffl	SYSPART_1,READIP1
;ReadIP1 = Part(1) : ReadIP2 = Part(2) : ReadIP3 = Part(3) : ReadIP4 = Part(4)
	movffl	SYSPART_2,READIP2
;ReadIP1 = Part(1) : ReadIP2 = Part(2) : ReadIP3 = Part(3) : ReadIP4 = Part(4)
	movffl	SYSPART_3,READIP3
;ReadIP1 = Part(1) : ReadIP2 = Part(2) : ReadIP3 = Part(3) : ReadIP4 = Part(4)
	movffl	SYSPART_4,READIP4
;PrintIP ReadIP1, ReadIP2, ReadIP3, ReadIP4 : CONSOLE_CRLF
	movff	READIP1,PRIP1
	movff	READIP2,PRIP2
	movff	READIP3,PRIP3
	movff	READIP4,PRIP4
	banksel	0
	rcall	PRINTIP
;PrintIP ReadIP1, ReadIP2, ReadIP3, ReadIP4 : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;ReadIPOk = 1
	movlw	1
	banksel	READIPOK
	movwf	READIPOK,BANKED
	banksel	0
	return

;********************************************************************************

;Source: SerialRxBuffer.h (87)
FN_SERRX_AVAILABLE
;SerRx_Available = 0
	banksel	SERRX_AVAILABLE
	clrf	SERRX_AVAILABLE,BANKED
;If SerRx_Head <> SerRx_Tail Then SerRx_Available = 1
	movff	SERRX_HEAD,SysWORDTempA
	movff	SERRX_HEAD_H,SysWORDTempA_H
	movff	SERRX_TAIL,SysWORDTempB
	movff	SERRX_TAIL_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF363
;If SerRx_Head <> SerRx_Tail Then SerRx_Available = 1
	movlw	1
	banksel	SERRX_AVAILABLE
	movwf	SERRX_AVAILABLE,BANKED
;If SerRx_Head <> SerRx_Tail Then SerRx_Available = 1
ENDIF363
	banksel	0
	return

;********************************************************************************

;Source: SerialRxBuffer.h (33)
SERRX_INIT
;SerRx_Head = 0
	banksel	SERRX_HEAD
	clrf	SERRX_HEAD,BANKED
	clrf	SERRX_HEAD_H,BANKED
;SerRx_Tail = 0
	clrf	SERRX_TAIL,BANKED
	clrf	SERRX_TAIL_H,BANKED
;UART1
;On Interrupt UART1ReceiveInterrupt Call SerRx_Isr
	bsf	PIE4,U1RXIE,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: SerialRxBuffer.h (47)
SERRX_ISR
;One character per interrupt. When the buffer is full the character is dropped
;Dim SerRx_Next As Word
;SerRx_Next = (SerRx_Head + 1) And SERRX_MASK
	movlw	1
	banksel	SERRX_HEAD
	addwf	SERRX_HEAD,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	banksel	SERRX_HEAD_H
	addwfc	SERRX_HEAD_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SERRX_NEXT
	banksel	SERRX_NEXT_H
	clrf	SERRX_NEXT_H,BANKED
;If SerRx_Next <> SerRx_Tail Then
	movff	SERRX_NEXT,SysWORDTempA
	movff	SERRX_NEXT_H,SysWORDTempA_H
	movff	SERRX_TAIL,SysWORDTempB
	movff	SERRX_TAIL_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE361_1
;SerRx_Buffer(SerRx_Head) = U1RXB
	lfsr	0,SERRX_BUFFER
	banksel	SERRX_HEAD
	movf	SERRX_HEAD,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	SERRX_HEAD_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	U1RXB,INDF0
;SerRx_Head = SerRx_Next
	movff	SERRX_NEXT,SERRX_HEAD
	movff	SERRX_NEXT_H,SERRX_HEAD_H
;Else
	bra	ENDIF361
ELSE361_1
;SerRx_Next = U1RXB
	movff	U1RXB,SERRX_NEXT
	banksel	SERRX_NEXT_H
	clrf	SERRX_NEXT_H,BANKED
;End If
ENDIF361
;U1RXEN = 1
	banksel	U1CON0
	bsf	U1CON0,U1RXEN,BANKED
;U1ERRIR=0
	clrf	U1ERRIR,BANKED
;if ( U1FERIF = 1 ) then
	btfss	U1ERRIR,U1FERIF,BANKED
	bra	ENDIF362
;UART1 error: restart
;ON_U1CON1 = 0
	bcf	U1CON1,ON_U1CON1,BANKED
;ON_U1CON1 = 1
	bsf	U1CON1,ON_U1CON1,BANKED
;end if
ENDIF362
	banksel	0
	return

;********************************************************************************

;Source: SerialRxBuffer.h (92)
FN_SERRX_READ
;Waits for a character
;Do While SerRx_Head = SerRx_Tail
SysDoLoop_S21
	movff	serrx_head,SysWORDTempA
	movff	serrx_head_H,SysWORDTempA_H
	movff	serrx_tail,SysWORDTempB
	movff	serrx_tail_H,SysWORDTempB_H
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E21
;Loop
	bra	SysDoLoop_S21
SysDoLoop_E21
;SerRx_Read = SerRx_Buffer(SerRx_Tail)
	lfsr	0,SERRX_BUFFER
	banksel	SERRX_TAIL
	movf	SERRX_TAIL,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	SERRX_TAIL_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,SERRX_READ
;Two bytes: no interrupt in between, so the interrupt never sees half an update
;IntOff
	banksel	SYSINTSTATESAVE0
	bcf	SYSINTSTATESAVE0,1,BANKED
	btfsc	INTCON0,GIE,ACCESS
	bsf	SYSINTSTATESAVE0,1,BANKED
	bcf	INTCON0,GIE,ACCESS
;SerRx_Tail = (SerRx_Tail + 1) And SERRX_MASK
	movlw	1
	banksel	SERRX_TAIL
	addwf	SERRX_TAIL,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	banksel	SERRX_TAIL_H
	addwfc	SERRX_TAIL_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SERRX_TAIL
	banksel	SERRX_TAIL_H
	clrf	SERRX_TAIL_H,BANKED
;IntOn
	banksel	SYSINTSTATESAVE0
	btfss	SYSINTSTATESAVE0,1,BANKED
	bcf	INTCON0,GIE,ACCESS
	btfsc	SYSINTSTATESAVE0,1,BANKED
	bsf	INTCON0,GIE,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (1290)
SHOWENCSTATUS
;ShowWIZStatus
	bra	SHOWWIZSTATUS

;********************************************************************************

;Source: WIZ_Driver.h (579)
SHOWWIZSTATUS
;Dim WizShIndex As Byte
;CONSOLE_Print "W" : CONSOLE_Number WIZ_Model : CONSOLE_Print " version 0x" : CONSOLE_Print hex(WIZ_ChipVersion)
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable84
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable84
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable84
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "W" : CONSOLE_Number WIZ_Model : CONSOLE_Print " version 0x" : CONSOLE_Print hex(WIZ_ChipVersion)
	movff	WIZ_MODEL,CONVALUE
	movff	WIZ_MODEL_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "W" : CONSOLE_Number WIZ_Model : CONSOLE_Print " version 0x" : CONSOLE_Print hex(WIZ_ChipVersion)
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable110
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable110
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable110
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "W" : CONSOLE_Number WIZ_Model : CONSOLE_Print " version 0x" : CONSOLE_Print hex(WIZ_ChipVersion)
	movff	WIZ_CHIPVERSION,SYSVALTEMP
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  MAC "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable112
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable112
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable112
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;For WizShIndex = 0 To 5
;Legacy method
	banksel	WIZSHINDEX
	setf	WIZSHINDEX,BANKED
SysForLoop10
	incf	WIZSHINDEX,F,BANKED
;CONSOLE_Print hex(WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SHAR + WizShIndex))
	clrf	WIZRDSOCK,BANKED
	clrf	WIZRDBLK,BANKED
	movlw	9
	addwf	WIZSHINDEX,W,BANKED
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	btfsc	STATUS,C,ACCESS
	incf	WIZRDADDR_H,F,BANKED
	banksel	0
	call	FN_WIZ_READ
	movff	WIZ_READ,SYSVALTEMP
	call	FN__HEXPICAS
	lfsr	1,SYSSTRINGPARAM3
	lfsr	0,_HEXPICAS
	call	SYSCOPYSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*0
	banksel	0
	call	CONSOLE_PRINT
;If WizShIndex < 5 Then CONSOLE_Print ":"
	movlw	5
	banksel	WIZSHINDEX
	subwf	WIZSHINDEX,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF152
;If WizShIndex < 5 Then CONSOLE_Print ":"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;If WizShIndex < 5 Then CONSOLE_Print ":"
ENDIF152
;Next
	movlw	5
	banksel	WIZSHINDEX
	subwf	WIZSHINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop10
SysForLoopEnd10
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	banksel	0
	call	CONSOLE_CRLF
;CONSOLE_Print "IP "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable67
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable67
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable67
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*3
	banksel	0
	call	CONSOLE_PRINT
;WIZ_PrintIP WIZ_SIPR
	movlw	15
	banksel	WIZPRADDR
	movwf	WIZPRADDR,BANKED
	clrf	WIZPRADDR_H,BANKED
	banksel	0
	call	WIZ_PRINTIP
;CONSOLE_Print "  mask "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable68
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable68
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable68
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	CONSOLE_PRINT
;WIZ_PrintIP WIZ_SUBR
	movlw	5
	banksel	WIZPRADDR
	movwf	WIZPRADDR,BANKED
	clrf	WIZPRADDR_H,BANKED
	banksel	0
	call	WIZ_PRINTIP
;CONSOLE_Print "  gateway "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable69
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable69
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable69
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;WIZ_PrintIP WIZ_GAR
	movlw	1
	banksel	WIZPRADDR
	movwf	WIZPRADDR,BANKED
	clrf	WIZPRADDR_H,BANKED
	banksel	0
	call	WIZ_PRINTIP
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;CONSOLE_Print "Link "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable113
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable113
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable113
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*5
	banksel	0
	call	CONSOLE_PRINT
;If WIZ_LinkIsUp = 1 Then
	call	FN_WIZ_LINKISUP
	banksel	WIZ_LINKISUP
	decf	WIZ_LINKISUP,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE154_1
;CONSOLE_Print "up"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable114
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable114
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable114
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*2
	banksel	0
	call	CONSOLE_PRINT
;Else
	bra	ENDIF154
ELSE154_1
;CONSOLE_Print "down"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable115
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable115
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable115
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*4
	banksel	0
	call	CONSOLE_PRINT
;End If
ENDIF154
;CONSOLE_Print " (0x" : CONSOLE_Print hex(WIZ_LinkRegister) : CONSOLE_Print ")  sockets"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable116
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable116
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable116
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*4
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " (0x" : CONSOLE_Print hex(WIZ_LinkRegister) : CONSOLE_Print ")  sockets"
	call	FN_WIZ_LINKREGISTER
	movff	WIZ_LINKREGISTER,SYSVALTEMP
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " (0x" : CONSOLE_Print hex(WIZ_LinkRegister) : CONSOLE_Print ")  sockets"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable117
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable117
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable117
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;For WizShIndex = 0 To 7
;Legacy method
	banksel	WIZSHINDEX
	setf	WIZSHINDEX,BANKED
SysForLoop11
	incf	WIZSHINDEX,F,BANKED
;CONSOLE_Print " " : CONSOLE_Print hex(WIZ_Status(WizShIndex))
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " " : CONSOLE_Print hex(WIZ_Status(WizShIndex))
	movff	WIZSHINDEX,WIZSTSOCK
	call	FN_WIZ_STATUS
	movff	WIZ_STATUS,SYSVALTEMP
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;Next
	movlw	7
	banksel	WIZSHINDEX
	subwf	WIZSHINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop11
SysForLoopEnd11
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	banksel	0
	call	CONSOLE_CRLF
;The SPI error flags seen since start-up, and the reads / writes that found one
;CONSOLE_Print "SPI flags 0x" : CONSOLE_Print hex(WIZ_SpiFlags)
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable118
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable118
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable118
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "SPI flags 0x" : CONSOLE_Print hex(WIZ_SpiFlags)
	movff	WIZ_SPIFLAGS,SYSVALTEMP
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;If (WIZ_SpiFlags And WIZ_SPIF_RXRE) <> 0 Then CONSOLE_Print " RXRE"
	movlw	1
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF156
;If (WIZ_SpiFlags And WIZ_SPIF_RXRE) <> 0 Then CONSOLE_Print " RXRE"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable90
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable90
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable90
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*5
	banksel	0
	call	CONSOLE_PRINT
;If (WIZ_SpiFlags And WIZ_SPIF_RXRE) <> 0 Then CONSOLE_Print " RXRE"
ENDIF156
;If (WIZ_SpiFlags And WIZ_SPIF_TXWE) <> 0 Then CONSOLE_Print " TXWE"
	movlw	2
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF157
;If (WIZ_SpiFlags And WIZ_SPIF_TXWE) <> 0 Then CONSOLE_Print " TXWE"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable91
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable91
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable91
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*5
	banksel	0
	call	CONSOLE_PRINT
;If (WIZ_SpiFlags And WIZ_SPIF_TXWE) <> 0 Then CONSOLE_Print " TXWE"
ENDIF157
;If (WIZ_SpiFlags And WIZ_SPIF_RXOIF) <> 0 Then CONSOLE_Print " RXOIF"
	movlw	4
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF158
;If (WIZ_SpiFlags And WIZ_SPIF_RXOIF) <> 0 Then CONSOLE_Print " RXOIF"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable92
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable92
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable92
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;If (WIZ_SpiFlags And WIZ_SPIF_RXOIF) <> 0 Then CONSOLE_Print " RXOIF"
ENDIF158
;If (WIZ_SpiFlags And WIZ_SPIF_TXUIF) <> 0 Then CONSOLE_Print " TXUIF"
	movlw	8
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF159
;If (WIZ_SpiFlags And WIZ_SPIF_TXUIF) <> 0 Then CONSOLE_Print " TXUIF"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable93
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable93
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable93
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;If (WIZ_SpiFlags And WIZ_SPIF_TXUIF) <> 0 Then CONSOLE_Print " TXUIF"
ENDIF159
;CONSOLE_Print "  errors " : CONSOLE_Number WIZ_SpiErrors
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable119
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable119
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable119
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  errors " : CONSOLE_Number WIZ_SpiErrors
	movff	WIZ_SPIERRORS,CONVALUE
	movff	WIZ_SPIERRORS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Source: ENC28J60_SNTP.h (351)
FN_SNTP_DAYSINMONTH
;Select Case MonthNo
;Case 4, 6, 9, 11
SysSelect4Case1
	movlw	4
	banksel	MONTHNO
	subwf	MONTHNO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect4Case1Val2
	bra	SysSelect4Case1Body
SysSelect4Case1Val2
	movlw	6
	subwf	MONTHNO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect4Case1Val3
	bra	SysSelect4Case1Body
SysSelect4Case1Val3
	movlw	9
	subwf	MONTHNO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect4Case1Val4
	bra	SysSelect4Case1Body
SysSelect4Case1Val4
	movlw	11
	subwf	MONTHNO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect4Case2
SysSelect4Case1Body
;SNTP_DaysInMonth = 30
	movlw	30
	banksel	SNTP_DAYSINMONTH
	movwf	SNTP_DAYSINMONTH,BANKED
;Case 2
	bra	SysSelectEnd4
SysSelect4Case2
	movlw	2
	subwf	MONTHNO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect4Case3
;SNTP_DaysInMonth = 28
	movlw	28
	banksel	SNTP_DAYSINMONTH
	movwf	SNTP_DAYSINMONTH,BANKED
;If SNTP_IsLeap(MonthYear) Then SNTP_DaysInMonth = 29
	movff	MONTHYEAR,LEAPYEAR
	movff	MONTHYEAR_H,LEAPYEAR_H
	banksel	0
	rcall	FN_SNTP_ISLEAP
	banksel	SNTP_ISLEAP
	movf	SNTP_ISLEAP,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF304
;If SNTP_IsLeap(MonthYear) Then SNTP_DaysInMonth = 29
	movlw	29
	movwf	SNTP_DAYSINMONTH,BANKED
;If SNTP_IsLeap(MonthYear) Then SNTP_DaysInMonth = 29
ENDIF304
;Case Else
	bra	SysSelectEnd4
SysSelect4Case3
;SNTP_DaysInMonth = 31
	movlw	31
	banksel	SNTP_DAYSINMONTH
	movwf	SNTP_DAYSINMONTH,BANKED
;End Select
SysSelectEnd4
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (119)
SNTP_INIT
;RAM is not cleared at reset
;SNTP_Valid = 0
	banksel	SNTP_VALID
	clrf	SNTP_VALID,BANKED
;SNTP_Stratum = 0
	clrf	SNTP_STRATUM,BANKED
;SNTP_Nonce = 0
	clrf	SNTP_NONCE,BANKED
	clrf	SNTP_NONCE_H,BANKED
	clrf	SNTP_NONCE_U,BANKED
	clrf	SNTP_NONCE_E,BANKED
;SNTP_Rejected = 0
	clrf	SNTP_REJECTED,BANKED
;SNTP_Rejects = 0
	clrf	SNTP_REJECTS,BANKED
	clrf	SNTP_REJECTS_H,BANKED
;SNTP_Held = 0
	clrf	SNTP_HELD,BANKED
;SNTP_SetServer SNTP_SERVER_IP1, SNTP_SERVER_IP2, SNTP_SERVER_IP3, SNTP_SERVER_IP4
	movlw	192
	movwf	SNTPSET1,BANKED
	movlw	168
	movwf	SNTPSET2,BANKED
	clrf	SNTPSET3,BANKED
	movlw	250
	movwf	SNTPSET4,BANKED
	banksel	0
	call	SNTP_SETSERVER
;Stat_SntpRequests = 0
	banksel	STAT_SNTPREQUESTS
	clrf	STAT_SNTPREQUESTS,BANKED
	clrf	STAT_SNTPREQUESTS_H,BANKED
;Stat_SntpReplies = 0
	clrf	STAT_SNTPREPLIES,BANKED
	clrf	STAT_SNTPREPLIES_H,BANKED
;Stat_SntpBad = 0
	clrf	STAT_SNTPBAD,BANKED
	clrf	STAT_SNTPBAD_H,BANKED
;Stat_SntpTimeouts = 0
	clrf	STAT_SNTPTIMEOUTS,BANKED
	clrf	STAT_SNTPTIMEOUTS_H,BANKED
;Stat_SntpNoRoute = 0
	clrf	STAT_SNTPNOROUTE,BANKED
	clrf	STAT_SNTPNOROUTE_H,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (343)
FN_SNTP_ISLEAP
;SNTP_IsLeap = 0
	banksel	SNTP_ISLEAP
	clrf	SNTP_ISLEAP,BANKED
;If LeapYear Mod 4 = 0 Then
	movff	LEAPYEAR,SysWORDTempA
	movff	LEAPYEAR_H,SysWORDTempA_H
	movlw	4
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSDIVSUB16
	movff	SysWORDTempX,SysTemp1
	movff	SysWORDTempX_H,SysTemp1_H
	movff	SysTemp1,SysWORDTempA
	movff	SysTemp1_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF302
;SNTP_IsLeap = 1
	movlw	1
	banksel	SNTP_ISLEAP
	movwf	SNTP_ISLEAP,BANKED
;If LeapYear Mod 100 = 0 And LeapYear Mod 400 <> 0 Then SNTP_IsLeap = 0
	movff	LEAPYEAR,SysWORDTempA
	movff	LEAPYEAR_H,SysWORDTempA_H
	movlw	100
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSDIVSUB16
	movff	SysWORDTempX,SysTemp1
	movff	SysWORDTempX_H,SysTemp1_H
	movff	LEAPYEAR,SysWORDTempA
	movff	LEAPYEAR_H,SysWORDTempA_H
	movlw	144
	movwf	SysWORDTempB,ACCESS
	movlw	1
	movwf	SysWORDTempB_H,ACCESS
	call	SYSDIVSUB16
	movff	SysWORDTempX,SysTemp2
	movff	SysWORDTempX_H,SysTemp2_H
	movff	SysTemp1,SysWORDTempA
	movff	SysTemp1_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	movff	SysByteTempX,SysTemp3
	movff	SysTemp2,SysWORDTempA
	movff	SysTemp2_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF303
;If LeapYear Mod 100 = 0 And LeapYear Mod 400 <> 0 Then SNTP_IsLeap = 0
	banksel	SNTP_ISLEAP
	clrf	SNTP_ISLEAP,BANKED
;If LeapYear Mod 100 = 0 And LeapYear Mod 400 <> 0 Then SNTP_IsLeap = 0
ENDIF303
;End If
ENDIF302
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (306)
SNTP_NOW
;UTC now into SNTP_Year, SNTP_Month, SNTP_Day, SNTP_Hour, SNTP_Minute, SNTP_Second
;Dim SntpUnix, SntpDays, SntpRest As Long
;Dim SntpDaysInYear As Word
;Dim SntpHourSeconds As Long
;Dim SntpMonthDays As Byte
;SntpUnix = SNTP_Seconds - SNTP_UNIX_OFFSET + (Millis() - SNTP_SyncMillis) / 1000
	call	FN_MILLIS
	banksel	SNTP_SYNCMILLIS
	movf	SNTP_SYNCMILLIS,W,BANKED
	banksel	MILLIS
	subwf	MILLIS,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	SNTP_SYNCMILLIS_H
	movf	SNTP_SYNCMILLIS_H,W,BANKED
	banksel	MILLIS_H
	subwfb	MILLIS_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	banksel	SNTP_SYNCMILLIS_U
	movf	SNTP_SYNCMILLIS_U,W,BANKED
	banksel	MILLIS_U
	subwfb	MILLIS_U,W,BANKED
	banksel	SYSTEMP1_U
	movwf	SysTemp1_U,BANKED
	banksel	SNTP_SYNCMILLIS_E
	movf	SNTP_SYNCMILLIS_E,W,BANKED
	banksel	MILLIS_E
	subwfb	MILLIS_E,W,BANKED
	banksel	SYSTEMP1_E
	movwf	SysTemp1_E,BANKED
	movff	SysTemp1,SysLONGTempA
	movff	SysTemp1_H,SysLONGTempA_H
	movff	SysTemp1_U,SysLONGTempA_U
	movff	SysTemp1_E,SysLONGTempA_E
	movlw	232
	movwf	SysLONGTempB,ACCESS
	movlw	3
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movlw	128
	banksel	SNTP_SECONDS
	subwf	SNTP_SECONDS,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	126
	banksel	SNTP_SECONDS_H
	subwfb	SNTP_SECONDS_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movlw	170
	banksel	SNTP_SECONDS_U
	subwfb	SNTP_SECONDS_U,W,BANKED
	banksel	SYSTEMP1_U
	movwf	SysTemp1_U,BANKED
	movlw	131
	banksel	SNTP_SECONDS_E
	subwfb	SNTP_SECONDS_E,W,BANKED
	banksel	SYSTEMP1_E
	movwf	SysTemp1_E,BANKED
	movf	SysLONGTempA,W,ACCESS
	addwf	SysTemp1,W,BANKED
	banksel	SNTPUNIX
	movwf	SNTPUNIX,BANKED
	movf	SysLONGTempA_H,W,ACCESS
	banksel	SYSTEMP1_H
	addwfc	SysTemp1_H,W,BANKED
	banksel	SNTPUNIX_H
	movwf	SNTPUNIX_H,BANKED
	movf	SysLONGTempA_U,W,ACCESS
	banksel	SYSTEMP1_U
	addwfc	SysTemp1_U,W,BANKED
	banksel	SNTPUNIX_U
	movwf	SNTPUNIX_U,BANKED
	movf	SysLONGTempA_E,W,ACCESS
	banksel	SYSTEMP1_E
	addwfc	SysTemp1_E,W,BANKED
	banksel	SNTPUNIX_E
	movwf	SNTPUNIX_E,BANKED
;SntpDays = SntpUnix / 86400
	movff	SNTPUNIX,SysLONGTempA
	movff	SNTPUNIX_H,SysLONGTempA_H
	movff	SNTPUNIX_U,SysLONGTempA_U
	movff	SNTPUNIX_E,SysLONGTempA_E
	movlw	128
	movwf	SysLONGTempB,ACCESS
	movlw	81
	movwf	SysLONGTempB_H,ACCESS
	movlw	1
	movwf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movff	SysLONGTempA,SNTPDAYS
	movff	SysLONGTempA_H,SNTPDAYS_H
	movff	SysLONGTempA_U,SNTPDAYS_U
	movff	SysLONGTempA_E,SNTPDAYS_E
;SntpRest = SntpUnix - SntpDays * 86400
	movff	SNTPDAYS,SysLONGTempA
	movff	SNTPDAYS_H,SysLONGTempA_H
	movff	SNTPDAYS_U,SysLONGTempA_U
	movff	SNTPDAYS_E,SysLONGTempA_E
	movlw	128
	movwf	SysLONGTempB,ACCESS
	movlw	81
	movwf	SysLONGTempB_H,ACCESS
	movlw	1
	movwf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSMULTSUB32
	movf	SysLONGTempX,W,ACCESS
	banksel	SNTPUNIX
	subwf	SNTPUNIX,W,BANKED
	movwf	SNTPREST,BANKED
	movf	SysLONGTempX_H,W,ACCESS
	subwfb	SNTPUNIX_H,W,BANKED
	movwf	SNTPREST_H,BANKED
	movf	SysLONGTempX_U,W,ACCESS
	subwfb	SNTPUNIX_U,W,BANKED
	movwf	SNTPREST_U,BANKED
	movf	SysLONGTempX_E,W,ACCESS
	subwfb	SNTPUNIX_E,W,BANKED
	movwf	SNTPREST_E,BANKED
;SNTP_Hour = SntpRest / 3600
	movff	SNTPREST,SysLONGTempA
	movff	SNTPREST_H,SysLONGTempA_H
	movff	SNTPREST_U,SysLONGTempA_U
	movff	SNTPREST_E,SysLONGTempA_E
	movlw	16
	movwf	SysLONGTempB,ACCESS
	movlw	14
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movff	SysLONGTempA,SNTP_HOUR
;In Long: SNTP_Hour * 3600 is worked out in Word and overflows from 19:00 (19 * 3600 = 68400)
;SntpHourSeconds = SNTP_Hour
	movff	SNTP_HOUR,SNTPHOURSECONDS
	banksel	SNTPHOURSECONDS_H
	clrf	SNTPHOURSECONDS_H,BANKED
	clrf	SNTPHOURSECONDS_U,BANKED
	clrf	SNTPHOURSECONDS_E,BANKED
;SntpHourSeconds = SntpHourSeconds * 3600
	movff	SNTPHOURSECONDS,SysLONGTempA
	movff	SNTPHOURSECONDS_H,SysLONGTempA_H
	movff	SNTPHOURSECONDS_U,SysLONGTempA_U
	movff	SNTPHOURSECONDS_E,SysLONGTempA_E
	movlw	16
	movwf	SysLONGTempB,ACCESS
	movlw	14
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSMULTSUB32
	movff	SysLONGTempX,SNTPHOURSECONDS
	movff	SysLONGTempX_H,SNTPHOURSECONDS_H
	movff	SysLONGTempX_U,SNTPHOURSECONDS_U
	movff	SysLONGTempX_E,SNTPHOURSECONDS_E
;SntpRest = SntpRest - SntpHourSeconds
	banksel	SNTPHOURSECONDS
	movf	SNTPHOURSECONDS,W,BANKED
	subwf	SNTPREST,F,BANKED
	movf	SNTPHOURSECONDS_H,W,BANKED
	subwfb	SNTPREST_H,F,BANKED
	movf	SNTPHOURSECONDS_U,W,BANKED
	subwfb	SNTPREST_U,F,BANKED
	movf	SNTPHOURSECONDS_E,W,BANKED
	subwfb	SNTPREST_E,F,BANKED
;SNTP_Minute = SntpRest / 60
	movff	SNTPREST,SysLONGTempA
	movff	SNTPREST_H,SysLONGTempA_H
	movff	SNTPREST_U,SysLONGTempA_U
	movff	SNTPREST_E,SysLONGTempA_E
	movlw	60
	movwf	SysLONGTempB,ACCESS
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movff	SysLONGTempA,SNTP_MINUTE
;SNTP_Second = SntpRest - SNTP_Minute * 60
	banksel	SNTP_MINUTE
	movf	SNTP_MINUTE,W,BANKED
	mullw	60
	movf	PRODL,W,ACCESS
	subwf	SNTPREST,W,BANKED
	movwf	SNTP_SECOND,BANKED
;SNTP_Year = 1970
	movlw	178
	movwf	SNTP_YEAR,BANKED
	movlw	7
	movwf	SNTP_YEAR_H,BANKED
;Do
SysDoLoop_S14
;SntpDaysInYear = 365
	movlw	109
	movwf	SNTPDAYSINYEAR,BANKED
	movlw	1
	movwf	SNTPDAYSINYEAR_H,BANKED
;If SNTP_IsLeap(SNTP_Year) Then SntpDaysInYear = 366
	movff	SNTP_YEAR,LEAPYEAR
	movff	SNTP_YEAR_H,LEAPYEAR_H
	banksel	0
	rcall	FN_SNTP_ISLEAP
	banksel	SNTP_ISLEAP
	movf	SNTP_ISLEAP,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF299
;If SNTP_IsLeap(SNTP_Year) Then SntpDaysInYear = 366
	movlw	110
	movwf	SNTPDAYSINYEAR,BANKED
	movlw	1
	movwf	SNTPDAYSINYEAR_H,BANKED
;If SNTP_IsLeap(SNTP_Year) Then SntpDaysInYear = 366
ENDIF299
;If SntpDays < SntpDaysInYear Then Exit Do
	movff	SNTPDAYS,SysLONGTempA
	movff	SNTPDAYS_H,SysLONGTempA_H
	movff	SNTPDAYS_U,SysLONGTempA_U
	movff	SNTPDAYS_E,SysLONGTempA_E
	movff	SNTPDAYSINYEAR,SysLONGTempB
	movff	SNTPDAYSINYEAR_H,SysLONGTempB_H
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN32
	btfsc	SysByteTempX,0,ACCESS
;If SntpDays < SntpDaysInYear Then Exit Do
	bra	SysDoLoop_E14
;If SntpDays < SntpDaysInYear Then Exit Do
;SntpDays = SntpDays - SntpDaysInYear
	banksel	SNTPDAYSINYEAR
	movf	SNTPDAYSINYEAR,W,BANKED
	subwf	SNTPDAYS,F,BANKED
	movf	SNTPDAYSINYEAR_H,W,BANKED
	subwfb	SNTPDAYS_H,F,BANKED
	movlw	0
	subwfb	SNTPDAYS_U,F,BANKED
	movlw	0
	subwfb	SNTPDAYS_E,F,BANKED
;SNTP_Year++
	incf	SNTP_YEAR,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTP_YEAR_H,F,BANKED
;Loop
	bra	SysDoLoop_S14
SysDoLoop_E14
;SNTP_Month = 1
	movlw	1
	banksel	SNTP_MONTH
	movwf	SNTP_MONTH,BANKED
;Do
SysDoLoop_S15
;SntpMonthDays = SNTP_DaysInMonth(SNTP_Month, SNTP_Year)
	movff	SNTP_MONTH,MONTHNO
	movff	SNTP_YEAR,MONTHYEAR
	movff	SNTP_YEAR_H,MONTHYEAR_H
	banksel	0
	rcall	FN_SNTP_DAYSINMONTH
	movff	SNTP_DAYSINMONTH,SNTPMONTHDAYS
;If SntpDays < SntpMonthDays Then Exit Do
	movff	SNTPDAYS,SysLONGTempA
	movff	SNTPDAYS_H,SysLONGTempA_H
	movff	SNTPDAYS_U,SysLONGTempA_U
	movff	SNTPDAYS_E,SysLONGTempA_E
	movff	SNTPMONTHDAYS,SysLONGTempB
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSCOMPLESSTHAN32
	btfsc	SysByteTempX,0,ACCESS
;If SntpDays < SntpMonthDays Then Exit Do
	bra	SysDoLoop_E15
;If SntpDays < SntpMonthDays Then Exit Do
;SntpDays = SntpDays - SntpMonthDays
	banksel	SNTPMONTHDAYS
	movf	SNTPMONTHDAYS,W,BANKED
	subwf	SNTPDAYS,F,BANKED
	movlw	0
	subwfb	SNTPDAYS_H,F,BANKED
	movlw	0
	subwfb	SNTPDAYS_U,F,BANKED
	movlw	0
	subwfb	SNTPDAYS_E,F,BANKED
;SNTP_Month++
	incf	SNTP_MONTH,F,BANKED
;Loop
	bra	SysDoLoop_S15
SysDoLoop_E15
;SNTP_Day = SntpDays + 1
	banksel	SNTPDAYS
	incf	SNTPDAYS,W,BANKED
	movwf	SNTP_DAY,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (364)
SNTP_PRINTNOW
;UTC yyyy-mm-dd hh:mm:ss
;If SNTP_Valid = 0 Then
	banksel	SNTP_VALID
	movf	SNTP_VALID,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF305
;CONSOLE_Print "Time not set"
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable145
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable145
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable145
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*12
	banksel	0
	call	CONSOLE_PRINT
;Exit Sub
	return
;End If
ENDIF305
;SNTP_Now
	banksel	0
	rcall	SNTP_NOW
;CONSOLE_Number SNTP_Year : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Month : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Day
	movff	SNTP_YEAR,CONVALUE
	movff	SNTP_YEAR_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Number SNTP_Year : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Month : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Day
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable146
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable146
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable146
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Number SNTP_Year : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Month : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Day
	movff	SNTP_MONTH,TWODIGITS
	rcall	SNTP_PRINTTWO
;CONSOLE_Number SNTP_Year : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Month : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Day
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable146
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable146
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable146
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Number SNTP_Year : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Month : CONSOLE_Print "-" : SNTP_PrintTwo SNTP_Day
	movff	SNTP_DAY,TWODIGITS
	rcall	SNTP_PRINTTWO
;CONSOLE_Print " " : SNTP_PrintTwo SNTP_Hour : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Minute : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Second
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " " : SNTP_PrintTwo SNTP_Hour : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Minute : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Second
	movff	SNTP_HOUR,TWODIGITS
	rcall	SNTP_PRINTTWO
;CONSOLE_Print " " : SNTP_PrintTwo SNTP_Hour : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Minute : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Second
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " " : SNTP_PrintTwo SNTP_Hour : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Minute : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Second
	movff	SNTP_MINUTE,TWODIGITS
	rcall	SNTP_PRINTTWO
;CONSOLE_Print " " : SNTP_PrintTwo SNTP_Hour : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Minute : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Second
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print " " : SNTP_PrintTwo SNTP_Hour : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Minute : CONSOLE_Print ":" : SNTP_PrintTwo SNTP_Second
	movff	SNTP_SECOND,TWODIGITS
	rcall	SNTP_PRINTTWO
;CONSOLE_Print " UTC"
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable147
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable147
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable147
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*4
	banksel	0
	goto	CONSOLE_PRINT

;********************************************************************************

;Source: ENC28J60_SNTP.h (386)
SNTP_PRINTSTATS
;CONSOLE_Print "SNTP requests " : CONSOLE_Number Stat_SntpRequests
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable148
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable148
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable148
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*14
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "SNTP requests " : CONSOLE_Number Stat_SntpRequests
	movff	STAT_SNTPREQUESTS,CONVALUE
	movff	STAT_SNTPREQUESTS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  replies " : CONSOLE_Number Stat_SntpReplies
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable149
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable149
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable149
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  replies " : CONSOLE_Number Stat_SntpReplies
	movff	STAT_SNTPREPLIES,CONVALUE
	movff	STAT_SNTPREPLIES_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  bad " : CONSOLE_Number Stat_SntpBad
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable143
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable143
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable143
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*6
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  bad " : CONSOLE_Number Stat_SntpBad
	movff	STAT_SNTPBAD,CONVALUE
	movff	STAT_SNTPBAD_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  timeouts " : CONSOLE_Number Stat_SntpTimeouts
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable144
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable144
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable144
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  timeouts " : CONSOLE_Number Stat_SntpTimeouts
	movff	STAT_SNTPTIMEOUTS,CONVALUE
	movff	STAT_SNTPTIMEOUTS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  no route " : CONSOLE_Number Stat_SntpNoRoute
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable150
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable150
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable150
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  no route " : CONSOLE_Number Stat_SntpNoRoute
	movff	STAT_SNTPNOROUTE,CONVALUE
	movff	STAT_SNTPNOROUTE_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  stratum " : CONSOLE_Number SNTP_Stratum
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable151
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable151
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable151
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*10
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  stratum " : CONSOLE_Number SNTP_Stratum
	movff	SNTP_STRATUM,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  rejected " : CONSOLE_Number SNTP_Rejects
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable44
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable44
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable44
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  rejected " : CONSOLE_Number SNTP_Rejects
	movff	SNTP_REJECTS,CONVALUE
	movff	SNTP_REJECTS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Source: ENC28J60_SNTP.h (378)
SNTP_PRINTTWO
;If TwoDigits < 10 Then CONSOLE_Print "0"
	movlw	10
	banksel	TWODIGITS
	subwf	TWODIGITS,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF306
;If TwoDigits < 10 Then CONSOLE_Print "0"
	lfsr	1,SYSSTRINGPARAM5
	movlw	low StringTable60
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable60
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable60
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM5
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM5
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM5*1
	banksel	0
	call	CONSOLE_PRINT
;If TwoDigits < 10 Then CONSOLE_Print "0"
ENDIF306
;CONSOLE_Number TwoDigits
	movff	TWODIGITS,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	banksel	0
	goto	CONSOLE_NUMBER

;********************************************************************************

;Source: ENC28J60_SNTP.h (203)
SNTP_PROCESSREPLY
;A datagram from port 123 to our SNTP port is in EthFrame, UDP_SegLength bytes long
;If UDP_SegLength < UDP_HEADER_LENGTH + SNTP_MESSAGE_LENGTH Then
	movff	UDP_SEGLENGTH,SysWORDTempA
	movff	UDP_SEGLENGTH_H,SysWORDTempA_H
	movlw	56
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF288
;Stat_SntpBad++
	banksel	STAT_SNTPBAD
	incf	STAT_SNTPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF288
;Server mode, a usable stratum (0 is a "kiss-o'-death" refusal, 16 unsynchronised)
;If (EthFrame(SNTPO_FLAGS) And 7) <> SNTP_MODE_SERVER Or EthFrame(SNTPO_STRATUM) = 0 Or EthFrame(SNTPO_STRATUM) > 15 Then
	movlw	7
	banksel	SYSETHFRAME_42
	andwf	SYSETHFRAME_42,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	movlw	4
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp4
	movffl	SYSETHFRAME_43,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movffl	SYSETHFRAME_43,SysBYTETempB
	movlw	15
	movwf	SysBYTETempA,ACCESS
	call	SYSCOMPLESSTHAN
	banksel	SYSTEMP4
	movf	SysTemp4,W,BANKED
	iorwf	SysTemp3,W,BANKED
	movwf	SysTemp1,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	ENDIF289
;Stat_SntpBad++
	incf	STAT_SNTPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF289
;Leap indicator 3: the server's clock is not synchronised
;If (EthFrame(SNTPO_FLAGS) And SNTP_LEAP_ALARM) = SNTP_LEAP_ALARM Then
	movlw	192
	banksel	SYSETHFRAME_42
	andwf	SYSETHFRAME_42,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	movlw	192
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF290
;Stat_SntpBad++
	banksel	STAT_SNTPBAD
	incf	STAT_SNTPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF290
;Our latest request, copied back
;If EthFrame(SNTPO_ORIGINATE) <> SNTP_Nonce_E Or EthFrame(SNTPO_ORIGINATE + 1) <> SNTP_Nonce_U Or EthFrame(SNTPO_ORIGINATE + 2) <> SNTP_Nonce_H Or EthFrame(SNTPO_ORIGINATE + 3) <> [byte]SNTP_Nonce Then
	lfsr	0,ETHFRAME
	movlw	66
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	lfsr	0,ETHFRAME
	movlw	66
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp2
	lfsr	0,ETHFRAME
	movlw	66
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp3
	movffl	SYSETHFRAME_66,SysBYTETempA
	movff	SNTP_NONCE_E,SysBYTETempB
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	SysArrayTemp1,SysBYTETempA
	movff	SNTP_NONCE_U,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp4
	movff	SysArrayTemp2,SysBYTETempA
	movff	SNTP_NONCE_H,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp1
	movff	SysArrayTemp3,SysBYTETempA
	movff	SNTP_NONCE,SysBYTETempB
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysTemp4,W,BANKED
	movwf	SysTemp2,BANKED
	iorwf	SysTemp1,W,BANKED
	movwf	SysTemp3,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	ENDIF291
;Stat_SntpBad++
	incf	STAT_SNTPBAD,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPBAD_H,F,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF291
;SntpNew_E = EthFrame(SNTPO_TRANSMIT)
	movffl	SYSETHFRAME_82,SNTPNEW_E
;SntpNew_U = EthFrame(SNTPO_TRANSMIT + 1)
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,SNTPNEW_U
;SntpNew_H = EthFrame(SNTPO_TRANSMIT + 2)
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,SNTPNEW_H
;[byte]SntpNew = EthFrame(SNTPO_TRANSMIT + 3)
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,SNTPNEW
;Round to the nearest second with the top bit of the fraction
;If EthFrame(SNTPO_TRANSMIT + 4) >= 128 Then SntpNew++
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	4
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	128
	subwf	INDF0,W,ACCESS
	btfss	STATUS, C,ACCESS
	bra	ENDIF292
;If EthFrame(SNTPO_TRANSMIT + 4) >= 128 Then SntpNew++
	banksel	SNTPNEW
	incf	SNTPNEW,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTPNEW_H,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTPNEW_U,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTPNEW_E,F,BANKED
;If EthFrame(SNTPO_TRANSMIT + 4) >= 128 Then SntpNew++
ENDIF292
;Far from the running time: not used, the time runs on from the last good answer
;If SNTP_StepOk = 0 Then
	banksel	0
	rcall	FN_SNTP_STEPOK
	banksel	SNTP_STEPOK
	movf	SNTP_STEPOK,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF293
;SNTP_Rejected = 1
	movlw	1
	movwf	SNTP_REJECTED,BANKED
;SNTP_Answered = 1
	movlw	1
	movwf	SNTP_ANSWERED,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF293
;SNTP_Seconds = SntpNew
	movff	SNTPNEW,SNTP_SECONDS
	movff	SNTPNEW_H,SNTP_SECONDS_H
	movff	SNTPNEW_U,SNTP_SECONDS_U
	movff	SNTPNEW_E,SNTP_SECONDS_E
;SNTP_SyncMillis = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,SNTP_SYNCMILLIS
	movff	MILLIS_H,SNTP_SYNCMILLIS_H
	movff	MILLIS_U,SNTP_SYNCMILLIS_U
	movff	MILLIS_E,SNTP_SYNCMILLIS_E
;SNTP_Stratum = EthFrame(SNTPO_STRATUM)
	movffl	SYSETHFRAME_43,SNTP_STRATUM
;SNTP_Valid = 1
	movlw	1
	banksel	SNTP_VALID
	movwf	SNTP_VALID,BANKED
;SNTP_Answered = 1
	movlw	1
	movwf	SNTP_ANSWERED,BANKED
;Stat_SntpReplies++
	banksel	STAT_SNTPREPLIES
	incf	STAT_SNTPREPLIES,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPREPLIES_H,F,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (143)
FN_SNTP_REQUEST
;Ask the server for the time and wait for the answer. Returns 1 when the time was set
;Dim SntpSlot, SntpIndex As Byte
;Dim SntpStart As Long
;SNTP_Request = 0
	banksel	SNTP_REQUEST
	clrf	SNTP_REQUEST,BANKED
;No server (e.g. its name could not be resolved): counted as no route
;SntpSlot = ARP_NOT_FOUND
	setf	SNTPSLOT,BANKED
;The next hop first: resolving uses EthFrame
;If SNTP_ServerIP1 <> 0 Then SntpSlot = IP_ResolveNextHop(SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4)
	movf	SNTP_SERVERIP1,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF281
;If SNTP_ServerIP1 <> 0 Then SntpSlot = IP_ResolveNextHop(SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4)
	movff	SNTP_SERVERIP1,NEXTHOP1
	movff	SNTP_SERVERIP2,NEXTHOP2
	movff	SNTP_SERVERIP3,NEXTHOP3
	movff	SNTP_SERVERIP4,NEXTHOP4
	banksel	0
	call	FN_IP_RESOLVENEXTHOP
	movff	IP_RESOLVENEXTHOP,SNTPSLOT
;If SNTP_ServerIP1 <> 0 Then SntpSlot = IP_ResolveNextHop(SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4)
ENDIF281
;If SntpSlot = ARP_NOT_FOUND Then
	banksel	SNTPSLOT
	incf	SNTPSLOT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF282
;Stat_SntpNoRoute++
	banksel	STAT_SNTPNOROUTE
	incf	STAT_SNTPNOROUTE,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPNOROUTE_H,F,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF282
;For SntpIndex = 0 To SNTP_MESSAGE_LENGTH - 1
;Legacy method
	setf	SNTPINDEX,BANKED
SysForLoop26
	banksel	SNTPINDEX
	incf	SNTPINDEX,F,BANKED
;EthFrame(UDP_DATA + SntpIndex) = 0
	lfsr	0,ETHFRAME
	movlw	42
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	banksel	SNTPINDEX
	movf	SNTPINDEX,W,BANKED
	banksel	SYSTEMP2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	clrf	INDF0,ACCESS
;Next
	movff	SNTPINDEX,SysBYTETempA
	movlw	47
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN
	btfsc	SysByteTempX,0,ACCESS
	bra	SysForLoop26
SysForLoopEnd26
;EthFrame(SNTPO_FLAGS) = SNTP_REQUEST_FLAGS
	movlw	35
	banksel	SYSETHFRAME_42
	movwf	SYSETHFRAME_42,BANKED
;SNTP_Nonce++
	banksel	SNTP_NONCE
	incf	SNTP_NONCE,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTP_NONCE_H,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTP_NONCE_U,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTP_NONCE_E,F,BANKED
;EthFrame(SNTPO_TRANSMIT) = SNTP_Nonce_E
	movffl	SNTP_NONCE_E,SYSETHFRAME_82
;EthFrame(SNTPO_TRANSMIT + 1) = SNTP_Nonce_U
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	SNTP_NONCE_U,INDF0
;EthFrame(SNTPO_TRANSMIT + 2) = SNTP_Nonce_H
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	SNTP_NONCE_H,INDF0
;EthFrame(SNTPO_TRANSMIT + 3) = [byte]SNTP_Nonce
	lfsr	0,ETHFRAME
	movlw	82
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	SNTP_NONCE,INDF0
;UDP_SegLength = UDP_HEADER_LENGTH + SNTP_MESSAGE_LENGTH
	movlw	56
	movwf	UDP_SEGLENGTH,BANKED
	clrf	UDP_SEGLENGTH_H,BANKED
;IP_BuildHeaderTo SntpSlot, SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4, IP_PROTO_UDP, UDP_SegLength
	movff	SNTPSLOT,IPTOSLOT
	movff	SNTP_SERVERIP1,IPTO1
	movff	SNTP_SERVERIP2,IPTO2
	movff	SNTP_SERVERIP3,IPTO3
	movff	SNTP_SERVERIP4,IPTO4
	movlw	17
	banksel	IPTOPROTO
	movwf	IPTOPROTO,BANKED
	movff	UDP_SEGLENGTH,IPTOLENGTH
	movff	UDP_SEGLENGTH_H,IPTOLENGTH_H
	banksel	0
	call	IP_BUILDHEADERTO
;EthFrame(UDP_SRCPORT) = SNTP_LOCAL_PORT / 256
	movlw	195
	banksel	SYSETHFRAME_34
	movwf	SYSETHFRAME_34,BANKED
;EthFrame(UDP_SRCPORT + 1) = SNTP_LOCAL_PORT And 255
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	203
	movwf	INDF0,ACCESS
;EthFrame(UDP_DSTPORT) = 0
	banksel	SYSETHFRAME_36
	clrf	SYSETHFRAME_36,BANKED
;EthFrame(UDP_DSTPORT + 1) = SNTP_SERVER_PORT
	lfsr	0,ETHFRAME
	movlw	36
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	123
	movwf	INDF0,ACCESS
;EthFrame(UDP_LENGTH) = 0
	banksel	SYSETHFRAME_38
	clrf	SYSETHFRAME_38,BANKED
;EthFrame(UDP_LENGTH + 1) = UDP_HEADER_LENGTH + SNTP_MESSAGE_LENGTH
	lfsr	0,ETHFRAME
	movlw	38
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	1
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movlw	56
	movwf	INDF0,ACCESS
;UDP_SetChecksum
	banksel	0
	call	UDP_SETCHECKSUM
;SNTP_Answered = 0
	banksel	SNTP_ANSWERED
	clrf	SNTP_ANSWERED,BANKED
;SNTP_Rejected = 0
	clrf	SNTP_REJECTED,BANKED
;If ENC_Transmit(IP_Length + IP_VERHL) Then
	movlw	14
	banksel	IP_LENGTH
	addwf	IP_LENGTH,W,BANKED
	banksel	WIZUTLENGTH
	movwf	WIZUTLENGTH,BANKED
	movlw	0
	banksel	IP_LENGTH_H
	addwfc	IP_LENGTH_H,W,BANKED
	banksel	WIZUTLENGTH_H
	movwf	WIZUTLENGTH_H,BANKED
	banksel	0
	call	FN_ENC_TRANSMIT
	banksel	ENC_TRANSMIT
	movf	ENC_TRANSMIT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF285
;Stat_SntpRequests++
	banksel	STAT_SNTPREQUESTS
	incf	STAT_SNTPREQUESTS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPREQUESTS_H,F,BANKED
;Stat_UdpSent++
	incf	STAT_UDPSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_UDPSENT_H,F,BANKED
;End If
ENDIF285
;SntpStart = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,SNTPSTART
	movff	MILLIS_H,SNTPSTART_H
	movff	MILLIS_U,SNTPSTART_U
	movff	MILLIS_E,SNTPSTART_E
;Do While SNTP_Answered = 0 And Millis() - SntpStart < SNTP_TIMEOUT_MS
SysDoLoop_S13
	call	FN_MILLIS
	banksel	SNTPSTART
	movf	sntpstart,W,BANKED
	banksel	MILLIS
	subwf	millis,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	banksel	SNTPSTART_H
	movf	sntpstart_H,W,BANKED
	banksel	MILLIS_H
	subwfb	millis_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	banksel	SNTPSTART_U
	movf	sntpstart_U,W,BANKED
	banksel	MILLIS_U
	subwfb	millis_U,W,BANKED
	banksel	SYSTEMP1_U
	movwf	SysTemp1_U,BANKED
	banksel	SNTPSTART_E
	movf	sntpstart_E,W,BANKED
	banksel	MILLIS_E
	subwfb	millis_E,W,BANKED
	banksel	SYSTEMP1_E
	movwf	SysTemp1_E,BANKED
	movff	sntp_answered,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp3
	movff	SysTemp1,SysLONGTempA
	movff	SysTemp1_H,SysLONGTempA_H
	movff	SysTemp1_U,SysLONGTempA_U
	movff	SysTemp1_E,SysLONGTempA_E
	movlw	208
	movwf	SysLONGTempB,ACCESS
	movlw	7
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	call	SYSCOMPLESSTHAN32
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	andwf	SysByteTempX,W,ACCESS
	movwf	SysTemp4,BANKED
	btfss	SysTemp4,0,BANKED
	bra	SysDoLoop_E13
;ENC_Service
	banksel	0
	call	ENC_SERVICE
;Loop
	bra	SysDoLoop_S13
SysDoLoop_E13
;If SNTP_Answered = 0 Then
	banksel	SNTP_ANSWERED
	movf	SNTP_ANSWERED,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF286
;Stat_SntpTimeouts++
	banksel	STAT_SNTPTIMEOUTS
	incf	STAT_SNTPTIMEOUTS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SNTPTIMEOUTS_H,F,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF286
;Answered, but not used (SNTP_MAX_STEP_S)
;If SNTP_Rejected = 1 Then Exit Function
	decf	SNTP_REJECTED,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF287
;If SNTP_Rejected = 1 Then Exit Function
	banksel	0
	return
;If SNTP_Rejected = 1 Then Exit Function
ENDIF287
;SNTP_Request = 1
	movlw	1
	movwf	SNTP_REQUEST,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (139)
SNTP_SETSERVER
;SNTP_ServerIP1 = SntpSet1 : SNTP_ServerIP2 = SntpSet2 : SNTP_ServerIP3 = SntpSet3 : SNTP_ServerIP4 = SntpSet4
	movff	SNTPSET1,SNTP_SERVERIP1
;SNTP_ServerIP1 = SntpSet1 : SNTP_ServerIP2 = SntpSet2 : SNTP_ServerIP3 = SntpSet3 : SNTP_ServerIP4 = SntpSet4
	movff	SNTPSET2,SNTP_SERVERIP2
;SNTP_ServerIP1 = SntpSet1 : SNTP_ServerIP2 = SntpSet2 : SNTP_ServerIP3 = SntpSet3 : SNTP_ServerIP4 = SntpSet4
	movff	SNTPSET3,SNTP_SERVERIP3
;SNTP_ServerIP1 = SntpSet1 : SNTP_ServerIP2 = SntpSet2 : SNTP_ServerIP3 = SntpSet3 : SNTP_ServerIP4 = SntpSet4
	movff	SNTPSET4,SNTP_SERVERIP4
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (296)
SNTP_STEPDIFFERENCE
;SntpStepDiff = the distance between SntpNew and SntpStepRun (Longs are unsigned)
;If SntpNew > SntpStepRun Then
	movff	SNTPNEW,SysLONGTempB
	movff	SNTPNEW_H,SysLONGTempB_H
	movff	SNTPNEW_U,SysLONGTempB_U
	movff	SNTPNEW_E,SysLONGTempB_E
	movff	SNTPSTEPRUN,SysLONGTempA
	movff	SNTPSTEPRUN_H,SysLONGTempA_H
	movff	SNTPSTEPRUN_U,SysLONGTempA_U
	movff	SNTPSTEPRUN_E,SysLONGTempA_E
	call	SYSCOMPLESSTHAN32
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE298_1
;SntpStepDiff = SntpNew - SntpStepRun
	banksel	SNTPSTEPRUN
	movf	SNTPSTEPRUN,W,BANKED
	subwf	SNTPNEW,W,BANKED
	movwf	SNTPSTEPDIFF,BANKED
	movf	SNTPSTEPRUN_H,W,BANKED
	subwfb	SNTPNEW_H,W,BANKED
	movwf	SNTPSTEPDIFF_H,BANKED
	movf	SNTPSTEPRUN_U,W,BANKED
	subwfb	SNTPNEW_U,W,BANKED
	movwf	SNTPSTEPDIFF_U,BANKED
	movf	SNTPSTEPRUN_E,W,BANKED
	subwfb	SNTPNEW_E,W,BANKED
	movwf	SNTPSTEPDIFF_E,BANKED
;Else
	bra	ENDIF298
ELSE298_1
;SntpStepDiff = SntpStepRun - SntpNew
	banksel	SNTPNEW
	movf	SNTPNEW,W,BANKED
	subwf	SNTPSTEPRUN,W,BANKED
	movwf	SNTPSTEPDIFF,BANKED
	movf	SNTPNEW_H,W,BANKED
	subwfb	SNTPSTEPRUN_H,W,BANKED
	movwf	SNTPSTEPDIFF_H,BANKED
	movf	SNTPNEW_U,W,BANKED
	subwfb	SNTPSTEPRUN_U,W,BANKED
	movwf	SNTPSTEPDIFF_U,BANKED
	movf	SNTPNEW_E,W,BANKED
	subwfb	SNTPSTEPRUN_E,W,BANKED
	movwf	SNTPSTEPDIFF_E,BANKED
;End If
ENDIF298
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_SNTP.h (260)
FN_SNTP_STEPOK
;1 when the answer in SntpNew can be used: the first answer, one within SNTP_MAX_STEP_S of the running time, or
;one that agrees with the answer held last time. Otherwise the answer is held and 0 returned
;SNTP_StepOk = 1
	movlw	1
	banksel	SNTP_STEPOK
	movwf	SNTP_STEPOK,BANKED
;If SNTP_Valid = 0 Then Exit Function
	movf	SNTP_VALID,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF294
;If SNTP_Valid = 0 Then Exit Function
	banksel	0
	return
;If SNTP_Valid = 0 Then Exit Function
ENDIF294
;The running time: the last good answer plus the seconds since (each sum in a Long variable first)
;SntpStepRun = Millis() - SNTP_SyncMillis
	banksel	0
	call	FN_MILLIS
	banksel	SNTP_SYNCMILLIS
	movf	SNTP_SYNCMILLIS,W,BANKED
	banksel	MILLIS
	subwf	MILLIS,W,BANKED
	banksel	SNTPSTEPRUN
	movwf	SNTPSTEPRUN,BANKED
	movf	SNTP_SYNCMILLIS_H,W,BANKED
	banksel	MILLIS_H
	subwfb	MILLIS_H,W,BANKED
	banksel	SNTPSTEPRUN_H
	movwf	SNTPSTEPRUN_H,BANKED
	movf	SNTP_SYNCMILLIS_U,W,BANKED
	banksel	MILLIS_U
	subwfb	MILLIS_U,W,BANKED
	banksel	SNTPSTEPRUN_U
	movwf	SNTPSTEPRUN_U,BANKED
	movf	SNTP_SYNCMILLIS_E,W,BANKED
	banksel	MILLIS_E
	subwfb	MILLIS_E,W,BANKED
	banksel	SNTPSTEPRUN_E
	movwf	SNTPSTEPRUN_E,BANKED
;SntpStepRun = SntpStepRun / 1000
	movff	SNTPSTEPRUN,SysLONGTempA
	movff	SNTPSTEPRUN_H,SysLONGTempA_H
	movff	SNTPSTEPRUN_U,SysLONGTempA_U
	movff	SNTPSTEPRUN_E,SysLONGTempA_E
	movlw	232
	movwf	SysLONGTempB,ACCESS
	movlw	3
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movff	SysLONGTempA,SNTPSTEPRUN
	movff	SysLONGTempA_H,SNTPSTEPRUN_H
	movff	SysLONGTempA_U,SNTPSTEPRUN_U
	movff	SysLONGTempA_E,SNTPSTEPRUN_E
;SntpStepRun = SntpStepRun + SNTP_Seconds
	banksel	SNTP_SECONDS
	movf	SNTP_SECONDS,W,BANKED
	addwf	SNTPSTEPRUN,F,BANKED
	movf	SNTP_SECONDS_H,W,BANKED
	addwfc	SNTPSTEPRUN_H,F,BANKED
	movf	SNTP_SECONDS_U,W,BANKED
	addwfc	SNTPSTEPRUN_U,F,BANKED
	movf	SNTP_SECONDS_E,W,BANKED
	addwfc	SNTPSTEPRUN_E,F,BANKED
;SNTP_StepDifference
	banksel	0
	rcall	SNTP_STEPDIFFERENCE
;If SntpStepDiff <= SNTP_MAX_STEP_S Then
	movff	SNTPSTEPDIFF,SysLONGTempB
	movff	SNTPSTEPDIFF_H,SysLONGTempB_H
	movff	SNTPSTEPDIFF_U,SysLONGTempB_U
	movff	SNTPSTEPDIFF_E,SysLONGTempB_E
	movlw	10
	movwf	SysLONGTempA,ACCESS
	clrf	SysLONGTempA_H,ACCESS
	clrf	SysLONGTempA_U,ACCESS
	clrf	SysLONGTempA_E,ACCESS
	call	SYSCOMPLESSTHAN32
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF295
;SNTP_Held = 0
	banksel	SNTP_HELD
	clrf	SNTP_HELD,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF295
;The answer held last time, run on to now
;If SNTP_Held = 1 Then
	banksel	SNTP_HELD
	decf	SNTP_HELD,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF296
;SntpStepRun = Millis() - SNTP_HeldMillis
	banksel	0
	call	FN_MILLIS
	banksel	SNTP_HELDMILLIS
	movf	SNTP_HELDMILLIS,W,BANKED
	banksel	MILLIS
	subwf	MILLIS,W,BANKED
	banksel	SNTPSTEPRUN
	movwf	SNTPSTEPRUN,BANKED
	movf	SNTP_HELDMILLIS_H,W,BANKED
	banksel	MILLIS_H
	subwfb	MILLIS_H,W,BANKED
	banksel	SNTPSTEPRUN_H
	movwf	SNTPSTEPRUN_H,BANKED
	movf	SNTP_HELDMILLIS_U,W,BANKED
	banksel	MILLIS_U
	subwfb	MILLIS_U,W,BANKED
	banksel	SNTPSTEPRUN_U
	movwf	SNTPSTEPRUN_U,BANKED
	movf	SNTP_HELDMILLIS_E,W,BANKED
	banksel	MILLIS_E
	subwfb	MILLIS_E,W,BANKED
	banksel	SNTPSTEPRUN_E
	movwf	SNTPSTEPRUN_E,BANKED
;SntpStepRun = SntpStepRun / 1000
	movff	SNTPSTEPRUN,SysLONGTempA
	movff	SNTPSTEPRUN_H,SysLONGTempA_H
	movff	SNTPSTEPRUN_U,SysLONGTempA_U
	movff	SNTPSTEPRUN_E,SysLONGTempA_E
	movlw	232
	movwf	SysLONGTempB,ACCESS
	movlw	3
	movwf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	call	SYSDIVSUB32
	movff	SysLONGTempA,SNTPSTEPRUN
	movff	SysLONGTempA_H,SNTPSTEPRUN_H
	movff	SysLONGTempA_U,SNTPSTEPRUN_U
	movff	SysLONGTempA_E,SNTPSTEPRUN_E
;SntpStepRun = SntpStepRun + SNTP_HeldSeconds
	banksel	SNTP_HELDSECONDS
	movf	SNTP_HELDSECONDS,W,BANKED
	addwf	SNTPSTEPRUN,F,BANKED
	movf	SNTP_HELDSECONDS_H,W,BANKED
	addwfc	SNTPSTEPRUN_H,F,BANKED
	movf	SNTP_HELDSECONDS_U,W,BANKED
	addwfc	SNTPSTEPRUN_U,F,BANKED
	movf	SNTP_HELDSECONDS_E,W,BANKED
	addwfc	SNTPSTEPRUN_E,F,BANKED
;SNTP_StepDifference
	banksel	0
	rcall	SNTP_STEPDIFFERENCE
;If SntpStepDiff <= SNTP_MAX_STEP_S Then
	movff	SNTPSTEPDIFF,SysLONGTempB
	movff	SNTPSTEPDIFF_H,SysLONGTempB_H
	movff	SNTPSTEPDIFF_U,SysLONGTempB_U
	movff	SNTPSTEPDIFF_E,SysLONGTempB_E
	movlw	10
	movwf	SysLONGTempA,ACCESS
	clrf	SysLONGTempA_H,ACCESS
	clrf	SysLONGTempA_U,ACCESS
	clrf	SysLONGTempA_E,ACCESS
	call	SYSCOMPLESSTHAN32
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF297
;SNTP_Held = 0
	banksel	SNTP_HELD
	clrf	SNTP_HELD,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF297
;End If
ENDIF296
;Hold this answer for the next
;SNTP_HeldSeconds = SntpNew
	movff	SNTPNEW,SNTP_HELDSECONDS
	movff	SNTPNEW_H,SNTP_HELDSECONDS_H
	movff	SNTPNEW_U,SNTP_HELDSECONDS_U
	movff	SNTPNEW_E,SNTP_HELDSECONDS_E
;SNTP_HeldMillis = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,SNTP_HELDMILLIS
	movff	MILLIS_H,SNTP_HELDMILLIS_H
	movff	MILLIS_U,SNTP_HELDMILLIS_U
	movff	MILLIS_E,SNTP_HELDMILLIS_E
;SNTP_Held = 1
	movlw	1
	banksel	SNTP_HELD
	movwf	SNTP_HELD,BANKED
;SNTP_Rejects++
	incf	SNTP_REJECTS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SNTP_REJECTS_H,F,BANKED
;SNTP_StepOk = 0
	clrf	SNTP_STEPOK,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (659)
FN_SOLUTIONVALUE
;Value SolValueNo of PageSolution.htm: 1-24 the file name (one character each, space after the end); 25-30 the
;build time as numbers: year - 2000, month, day, hour, minute, second; 31-32 the build number, high and low byte;
;33-39 the time (as dashboard values 6-12); 40-43 the time server; 44 its stratum; 45-56 the chip name (one
;character each, space after the end); 57 the clock in MHz; 58 the supply in 0.1 V; 59 the SPI clock in 0.1 MHz
;Dim SolSpiTenths As Word
;SolutionValue = 0
	banksel	SOLUTIONVALUE
	clrf	SOLUTIONVALUE,BANKED
;If SolValueNo <= 24 Then
	movf	SOLVALUENO,W,BANKED
	sublw	24
	btfss	STATUS, C,ACCESS
	bra	ENDIF406
;SolutionValue = FwChar(FwName, SolValueNo)
	movlw	low FWNAME
	banksel	SYSFWTEXTHANDLER
	movwf	SysFWTEXTHandler,BANKED
	movlw	high FWNAME
	movwf	SysFWTEXTHandler_H,BANKED
	movff	SOLVALUENO,FWINDEX
	banksel	0
	call	FN_FWCHAR
	movff	FWCHAR,SOLUTIONVALUE
;Exit Function
	return
;End If
ENDIF406
;GCBBuildTimeStr is "MM-DD-YYYY HH:MM:SS"
;Select Case SolValueNo
;Case 25: SolutionValue = FwTwoDigits(9)
SysSelect8Case1
	movlw	25
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case2
;Case 25: SolutionValue = FwTwoDigits(9)
	movlw	9
	banksel	FWDIGITPOS
	movwf	FWDIGITPOS,BANKED
	banksel	0
	call	FN_FWTWODIGITS
	movff	FWTWODIGITS,SOLUTIONVALUE
;Case 26: SolutionValue = FwTwoDigits(1)
	bra	SysSelectEnd8
SysSelect8Case2
	movlw	26
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case3
;Case 26: SolutionValue = FwTwoDigits(1)
	movlw	1
	banksel	FWDIGITPOS
	movwf	FWDIGITPOS,BANKED
	banksel	0
	call	FN_FWTWODIGITS
	movff	FWTWODIGITS,SOLUTIONVALUE
;Case 27: SolutionValue = FwTwoDigits(4)
	bra	SysSelectEnd8
SysSelect8Case3
	movlw	27
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case4
;Case 27: SolutionValue = FwTwoDigits(4)
	movlw	4
	banksel	FWDIGITPOS
	movwf	FWDIGITPOS,BANKED
	banksel	0
	call	FN_FWTWODIGITS
	movff	FWTWODIGITS,SOLUTIONVALUE
;Case 28: SolutionValue = FwTwoDigits(12)
	bra	SysSelectEnd8
SysSelect8Case4
	movlw	28
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case5
;Case 28: SolutionValue = FwTwoDigits(12)
	movlw	12
	banksel	FWDIGITPOS
	movwf	FWDIGITPOS,BANKED
	banksel	0
	call	FN_FWTWODIGITS
	movff	FWTWODIGITS,SOLUTIONVALUE
;Case 29: SolutionValue = FwTwoDigits(15)
	bra	SysSelectEnd8
SysSelect8Case5
	movlw	29
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case6
;Case 29: SolutionValue = FwTwoDigits(15)
	movlw	15
	banksel	FWDIGITPOS
	movwf	FWDIGITPOS,BANKED
	banksel	0
	call	FN_FWTWODIGITS
	movff	FWTWODIGITS,SOLUTIONVALUE
;Case 30: SolutionValue = FwTwoDigits(18)
	bra	SysSelectEnd8
SysSelect8Case6
	movlw	30
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case7
;Case 30: SolutionValue = FwTwoDigits(18)
	movlw	18
	banksel	FWDIGITPOS
	movwf	FWDIGITPOS,BANKED
	banksel	0
	call	FN_FWTWODIGITS
	movff	FWTWODIGITS,SOLUTIONVALUE
;Case 31: SolutionValue = FwBuildNo_H
	bra	SysSelectEnd8
SysSelect8Case7
	movlw	31
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect8Case8
;Case 31: SolutionValue = FwBuildNo_H
	movff	FWBUILDNO_H,SOLUTIONVALUE
;Case 32: SolutionValue = [byte]FwBuildNo
	bra	SysSelectEnd8
SysSelect8Case8
	movlw	32
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelectEnd8
;Case 32: SolutionValue = [byte]FwBuildNo
	movff	FWBUILDNO,SOLUTIONVALUE
;End Select
SysSelectEnd8
;If SolValueNo >= 33 Then
	movlw	33
	banksel	SOLVALUENO
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ENDIF407
;If SolValueNo <= 39 Then SolutionValue = PageValue(SolValueNo - 27)
	movf	SOLVALUENO,W,BANKED
	sublw	39
	btfss	STATUS, C,ACCESS
	bra	ENDIF417
;If SolValueNo <= 39 Then SolutionValue = PageValue(SolValueNo - 27)
	lfsr	0,PAGEVALUE
	movf	SOLVALUENO,W,BANKED
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	27
	subwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	subwfb	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,SOLUTIONVALUE
;If SolValueNo <= 39 Then SolutionValue = PageValue(SolValueNo - 27)
ENDIF417
;End If
ENDIF407
;If SolValueNo = 40 Then SolutionValue = SNTP_ServerIP1
	movlw	40
	banksel	SOLVALUENO
	subwf	SOLVALUENO,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If SolValueNo = 40 Then SolutionValue = SNTP_ServerIP1
	movff	SNTP_SERVERIP1,SOLUTIONVALUE
;If SolValueNo = 40 Then SolutionValue = SNTP_ServerIP1
;If SolValueNo = 41 Then SolutionValue = SNTP_ServerIP2
	movlw	41
	subwf	SOLVALUENO,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If SolValueNo = 41 Then SolutionValue = SNTP_ServerIP2
	movff	SNTP_SERVERIP2,SOLUTIONVALUE
;If SolValueNo = 41 Then SolutionValue = SNTP_ServerIP2
;If SolValueNo = 42 Then SolutionValue = SNTP_ServerIP3
	movlw	42
	subwf	SOLVALUENO,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If SolValueNo = 42 Then SolutionValue = SNTP_ServerIP3
	movff	SNTP_SERVERIP3,SOLUTIONVALUE
;If SolValueNo = 42 Then SolutionValue = SNTP_ServerIP3
;If SolValueNo = 43 Then SolutionValue = SNTP_ServerIP4
	movlw	43
	subwf	SOLVALUENO,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If SolValueNo = 43 Then SolutionValue = SNTP_ServerIP4
	movff	SNTP_SERVERIP4,SOLUTIONVALUE
;If SolValueNo = 43 Then SolutionValue = SNTP_ServerIP4
;If SolValueNo = 44 Then SolutionValue = SNTP_Stratum
	movlw	44
	subwf	SOLVALUENO,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If SolValueNo = 44 Then SolutionValue = SNTP_Stratum
	movff	SNTP_STRATUM,SOLUTIONVALUE
;If SolValueNo = 44 Then SolutionValue = SNTP_Stratum
;If SolValueNo >= 45 Then
	movlw	45
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ENDIF413
;If SolValueNo <= 56 Then SolutionValue = FwChar(RigName, SolValueNo - 44)
	movf	SOLVALUENO,W,BANKED
	sublw	56
	btfss	STATUS, C,ACCESS
	bra	ENDIF418
;If SolValueNo <= 56 Then SolutionValue = FwChar(RigName, SolValueNo - 44)
	movlw	low RIGNAME
	banksel	SYSFWTEXTHANDLER
	movwf	SysFWTEXTHandler,BANKED
	movlw	high RIGNAME
	movwf	SysFWTEXTHandler_H,BANKED
	movlw	44
	banksel	SOLVALUENO
	subwf	SOLVALUENO,W,BANKED
	banksel	FWINDEX
	movwf	FWINDEX,BANKED
	banksel	0
	call	FN_FWCHAR
	movff	FWCHAR,SOLUTIONVALUE
;If SolValueNo <= 56 Then SolutionValue = FwChar(RigName, SolValueNo - 44)
ENDIF418
;End If
ENDIF413
;If SolValueNo = 57 Then SolutionValue = ChipMHz
	movlw	57
	banksel	SOLVALUENO
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF414
;If SolValueNo = 57 Then SolutionValue = ChipMHz
	movlw	64
	movwf	SOLUTIONVALUE,BANKED
;If SolValueNo = 57 Then SolutionValue = ChipMHz
ENDIF414
;If SolValueNo = 58 Then SolutionValue = SYSTEM_VDD_MV / 100
	movlw	58
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF415
;If SolValueNo = 58 Then SolutionValue = SYSTEM_VDD_MV / 100
	movlw	33
	movwf	SOLUTIONVALUE,BANKED
;If SolValueNo = 58 Then SolutionValue = SYSTEM_VDD_MV / 100
ENDIF415
;59: the SPI clock in 0.1 MHz, from the SPI1 setting in use: Fosc / (2 x (SPI1BAUD + 1))
;If SolValueNo = 59 Then
	movlw	59
	subwf	SOLVALUENO,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF416
;SolSpiTenths = ChipMHz * 5
	movlw	64
	movwf	SOLSPITENTHS,BANKED
	movlw	1
	movwf	SOLSPITENTHS_H,BANKED
;SolSpiTenths = SolSpiTenths / (SPI1BAUD + 1)
	banksel	SPI1BAUD
	incf	SPI1BAUD,W,BANKED
	banksel	SYSTEMP3
	movwf	SysTemp3,BANKED
	movff	SOLSPITENTHS,SysWORDTempA
	movff	SOLSPITENTHS_H,SysWORDTempA_H
	movff	SysTemp3,SysWORDTempB
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	rcall	SYSDIVSUB16
	movff	SysWORDTempA,SOLSPITENTHS
	movff	SysWORDTempA_H,SOLSPITENTHS_H
;SolutionValue = SolSpiTenths
	movff	SOLSPITENTHS,SOLUTIONVALUE
;End If
ENDIF416
	banksel	0
	return

;********************************************************************************

;Overloaded signature: BYTE:BYTE:, Source: hwspi.h (562)
SPIMODE489
;Supports newer SPI module using the specific SPI module
;SPI1CON0_EN = 0
	bcf	SPI1CON0,EN,BANKED
;SPI1CON1 = 0x00
	clrf	SPI1CON1,BANKED
;If SPIClockMode.0 = Off Then
	banksel	SPICLOCKMODE
	btfsc	SPICLOCKMODE,0,BANKED
	bra	ENDIF373
;SPI1CON1.CKE = 1
	banksel	SPI1CON1
	bsf	SPI1CON1,CKE,BANKED
;End If
ENDIF373
;If SPIClockMode.1 = On Then
	banksel	SPICLOCKMODE
	btfss	SPICLOCKMODE,1,BANKED
	bra	ENDIF374
;SPI1CON1.CKP = 1
	banksel	SPI1CON1
	bsf	SPI1CON1,CKP,BANKED
;End If
ENDIF374
;If SPIClockMode.2 = On Then
	banksel	SPICLOCKMODE
	btfss	SPICLOCKMODE,2,BANKED
	bra	ENDIF375
;SPI1CON1.SSP = 1
	banksel	SPI1CON1
	bsf	SPI1CON1,SSP,BANKED
;End If
ENDIF375
;Transfer
;SPI1CON2 = SPI1CON2 or 3
	movlw	3
	banksel	SPI1CON2
	iorwf	SPI1CON2,F,BANKED
;Select clock source
;SPI1CLK = SSP1_FOSC
	clrf	SPI1CLK,BANKED
;Supports newer SPI module using the specific SPI module
;1
;Select Case SPICurrentMode
;Case MasterUltraFast
SysSelect6Case1
	movlw	14
	banksel	SPICURRENTMODE
	subwf	SPICURRENTMODE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect6Case2
;assumed that 0 is fastest
;SPI1BAUD = 0
	banksel	SPI1BAUD
	clrf	SPI1BAUD,BANKED
;SPI1CON0.MST = 1
	bsf	SPI1CON0,MST,BANKED
;Case MasterFast
	bra	SysSelectEnd6
SysSelect6Case2
	movlw	13
	subwf	SPICURRENTMODE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect6Case3
;see CDF file for SPIBAUDRATE_SCRIPT
;SPI1BAUD = SPIBAUDRATE_SCRIPT
	movlw	3
	banksel	SPI1BAUD
	movwf	SPI1BAUD,BANKED
;SPI1CON0.MST = 1
	bsf	SPI1CON0,MST,BANKED
;Case Master
	bra	SysSelectEnd6
SysSelect6Case3
	movlw	12
	subwf	SPICURRENTMODE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect6Case4
;see CDF file for SPIBAUDRATE_SCRIPT_MASTER
;SPI1BAUD = SPIBAUDRATE_SCRIPT_MASTER
	movlw	7
	banksel	SPI1BAUD
	movwf	SPI1BAUD,BANKED
;SPI1CON0.MST = 1
	bsf	SPI1CON0,MST,BANKED
;Case MasterSlow
	bra	SysSelectEnd6
SysSelect6Case4
	movlw	11
	subwf	SPICURRENTMODE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect6Case5
;see CDF file for SPIBAUDRATE_SCRIPT_MASTERSLOW
;SPI1BAUD = SPIBAUDRATE_SCRIPT_MASTERSLOW
	movlw	31
	banksel	SPI1BAUD
	movwf	SPI1BAUD,BANKED
;SPI1CON0.MST = 1
	bsf	SPI1CON0,MST,BANKED
;Case Slave
	bra	SysSelectEnd6
SysSelect6Case5
	movf	SPICURRENTMODE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect6Case6
;SPI1CON0.MST = 0
	banksel	SPI1CON0
	bcf	SPI1CON0,MST,BANKED
;Case SlaveSS
	bra	SysSelectEnd6
SysSelect6Case6
	decf	SPICURRENTMODE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelectEnd6
;SPI1CON0.MST = 0
	banksel	SPI1CON0
	bcf	SPI1CON0,MST,BANKED
;End Select
SysSelectEnd6
;Enable SPI
;SPI1CON0_EN = 1
	banksel	SPI1CON0
	bsf	SPI1CON0,EN,BANKED
	return

;********************************************************************************

;Source: WIZ_Stack.h (309)
STACK_INIT
;RAM is not cleared at reset. The chip has its address from WIZ_Init
;Dim WizInitSock As Byte
;For WizInitSock = 0 To 3
;Legacy method
	banksel	WIZINITSOCK
	setf	WIZINITSOCK,BANKED
SysForLoop1
	incf	WIZINITSOCK,F,BANKED
;WIZ_StreamLength(WizInitSock) = 0
	clrf	SysArrayTemp1,BANKED
	clrf	SysArrayTemp1_H,BANKED
	lfsr	0,WIZ_STREAMLENGTH
	movf	WIZINITSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;WIZ_StreamOffset(WizInitSock) = 0
	clrf	SysArrayTemp1,BANKED
	clrf	SysArrayTemp1_H,BANKED
	lfsr	0,WIZ_STREAMOFFSET
	movf	WIZINITSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;WIZ_StreamClose(WizInitSock) = 0
	lfsr	0,WIZ_STREAMCLOSE
	movf	WIZINITSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Streaming(WizInitSock) = 0
	lfsr	0,WIZ_STREAMING
	movf	WIZINITSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Sending(WizInitSock) = 0
	lfsr	0,WIZ_SENDING
	movf	WIZINITSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Handled(WizInitSock) = 0
	lfsr	0,WIZ_HANDLED
	movf	WIZINITSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Idle(WizInitSock) = 0
	lfsr	0,WIZ_IDLE
	movf	WIZINITSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_LastState(WizInitSock) = 0
	lfsr	0,WIZ_LASTSTATE
	movf	WIZINITSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_SendStart(WizInitSock) = 0
	clrf	SysArrayTemp1,BANKED
	clrf	SysArrayTemp1_H,BANKED
	lfsr	0,WIZ_SENDSTART
	movf	WIZINITSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;Next
	movlw	3
	subwf	WIZINITSOCK,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop1
SysForLoopEnd1
;WIZ_LinkCount = 0
	banksel	WIZ_LINKCOUNT
	clrf	WIZ_LINKCOUNT,BANKED
;WIZ_LostCount = 0
	clrf	WIZ_LOSTCOUNT,BANKED
;Stack_EncResets = 0
	banksel	STACK_ENCRESETS
	clrf	STACK_ENCRESETS,BANKED
	clrf	STACK_ENCRESETS_H,BANKED
;Stack_EncResetReport = 0
	clrf	STACK_ENCRESETREPORT,BANKED
;Stack_LeaseFixed = 0
	clrf	STACK_LEASEFIXED,BANKED
;SPI error flags (WIZ_Driver.h): counted from here, reported to syslog when the count changes
;WIZ_SpiClear
	banksel	0
	call	WIZ_SPICLEAR
;Stack_SpiReported = 0
	banksel	STACK_SPIREPORTED
	clrf	STACK_SPIREPORTED,BANKED
	clrf	STACK_SPIREPORTED_H,BANKED
;TCP_Conn = 0
	banksel	TCP_CONN
	clrf	TCP_CONN,BANKED
;TCP_RxData = TCP_DATA
	movlw	54
	movwf	TCP_RXDATA,BANKED
	clrf	TCP_RXDATA_H,BANKED
;TCP_RxLength = 0
	clrf	TCP_RXLENGTH,BANKED
	clrf	TCP_RXLENGTH_H,BANKED
;TCP_NextClientPort = TCP_CLIENT_PORT_FIRST
	clrf	TCP_NEXTCLIENTPORT,BANKED
	movlw	192
	movwf	TCP_NEXTCLIENTPORT_H,BANKED
;WIZ_CurSock = 0
	banksel	WIZ_CURSOCK
	clrf	WIZ_CURSOCK,BANKED
;ENC_LinkUp = 0
	banksel	ENC_LINKUP
	clrf	ENC_LINKUP,BANKED
;Net_IP1 = MY_IP1 : Net_IP2 = MY_IP2 : Net_IP3 = MY_IP3 : Net_IP4 = MY_IP4
	movlw	192
	banksel	NET_IP1
	movwf	NET_IP1,BANKED
;Net_IP1 = MY_IP1 : Net_IP2 = MY_IP2 : Net_IP3 = MY_IP3 : Net_IP4 = MY_IP4
	movlw	168
	movwf	NET_IP2,BANKED
;Net_IP1 = MY_IP1 : Net_IP2 = MY_IP2 : Net_IP3 = MY_IP3 : Net_IP4 = MY_IP4
	clrf	NET_IP3,BANKED
;Net_IP1 = MY_IP1 : Net_IP2 = MY_IP2 : Net_IP3 = MY_IP3 : Net_IP4 = MY_IP4
	movlw	121
	movwf	NET_IP4,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	setf	NET_MASK1,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	setf	NET_MASK2,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	setf	NET_MASK3,BANKED
;Net_Mask1 = IP_NETMASK1 : Net_Mask2 = IP_NETMASK2 : Net_Mask3 = IP_NETMASK3 : Net_Mask4 = IP_NETMASK4
	clrf	NET_MASK4,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	movlw	192
	movwf	NET_GATEWAY1,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	movlw	168
	movwf	NET_GATEWAY2,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	clrf	NET_GATEWAY3,BANKED
;Net_Gateway1 = IP_GATEWAY1 : Net_Gateway2 = IP_GATEWAY2 : Net_Gateway3 = IP_GATEWAY3 : Net_Gateway4 = IP_GATEWAY4
	movlw	250
	movwf	NET_GATEWAY4,BANKED
;HTTP_Init
	banksel	0
	call	HTTP_INIT
;MQTT_Init
	call	MQTT_INIT
;WIZ_UdpPort = 0
	banksel	WIZ_UDPPORT
	clrf	WIZ_UDPPORT,BANKED
	clrf	WIZ_UDPPORT_H,BANKED
;UDP_SegLength = 0
	banksel	UDP_SEGLENGTH
	clrf	UDP_SEGLENGTH,BANKED
	clrf	UDP_SEGLENGTH_H,BANKED
;IP_Length = 0
	banksel	IP_LENGTH
	clrf	IP_LENGTH,BANKED
	clrf	IP_LENGTH_H,BANKED
;IP_RxBroadcast = 0
	clrf	IP_RXBROADCAST,BANKED
;Stat_UdpSent = 0
	banksel	STAT_UDPSENT
	clrf	STAT_UDPSENT,BANKED
	clrf	STAT_UDPSENT_H,BANKED
;DHCP_Init
	banksel	0
	call	DHCP_INIT
;SNTP_Init
	call	SNTP_INIT
;DNS_Init
	call	DNS_INIT
;Syslog_Init
	call	SYSLOG_INIT
;WIZ_SlotIP1 = 0 : WIZ_SlotIP2 = 0 : WIZ_SlotIP3 = 0 : WIZ_SlotIP4 = 0
	banksel	WIZ_SLOTIP1
	clrf	WIZ_SLOTIP1,BANKED
;WIZ_SlotIP1 = 0 : WIZ_SlotIP2 = 0 : WIZ_SlotIP3 = 0 : WIZ_SlotIP4 = 0
	clrf	WIZ_SLOTIP2,BANKED
;WIZ_SlotIP1 = 0 : WIZ_SlotIP2 = 0 : WIZ_SlotIP3 = 0 : WIZ_SlotIP4 = 0
	clrf	WIZ_SLOTIP3,BANKED
;WIZ_SlotIP1 = 0 : WIZ_SlotIP2 = 0 : WIZ_SlotIP3 = 0 : WIZ_SlotIP4 = 0
	clrf	WIZ_SLOTIP4,BANKED
;Stack_DhcpEvent = 0
	banksel	STACK_DHCPEVENT
	clrf	STACK_DHCPEVENT,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (1295)
STACK_PRINTSTATS
;HTTP_PrintStats
	call	HTTP_PRINTSTATS
;DHCP_PrintStats
	call	DHCP_PRINTSTATS
;SNTP_PrintStats
	call	SNTP_PRINTSTATS
;DNS_PrintStats
	call	DNS_PRINTSTATS
;Syslog_PrintStats
	call	SYSLOG_PRINTSTATS
;ShowWIZStatus
	goto	SHOWWIZSTATUS

;********************************************************************************

;Source: WIZ_Stack.h (397)
STACK_SETDNSSERVER
;The DNS server of the DHCP lease, else DNS_SERVER1-4. Not the lease's when its mask or gateway was not usable
;(Stack_LeaseFixed, IP_SetMaskGateway): the rest of that lease is not trusted
;If Stack_LeaseFixed = 1 Then
	banksel	STACK_LEASEFIXED
	decf	STACK_LEASEFIXED,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF37
;DNS_SetServer DNS_SERVER1, DNS_SERVER2, DNS_SERVER3, DNS_SERVER4
	movlw	192
	banksel	DNSSET1
	movwf	DNSSET1,BANKED
	movlw	168
	movwf	DNSSET2,BANKED
	clrf	DNSSET3,BANKED
	movlw	250
	movwf	DNSSET4,BANKED
	banksel	0
	call	DNS_SETSERVER
;Exit Sub
	return
;End If
ENDIF37
;If DHCP_Bound = 1 Then
	decf	DHCP_BOUND,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF38
;If DHCP_Dns1 <> 0 Then
	movf	DHCP_DNS1,F,ACCESS
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF39
;DNS_SetServer DHCP_Dns1, DHCP_Dns2, DHCP_Dns3, DHCP_Dns4
	movff	DHCP_DNS1,DNSSET1
	movff	DHCP_DNS2,DNSSET2
	movff	DHCP_DNS3,DNSSET3
	movff	DHCP_DNS4,DNSSET4
	banksel	0
	call	DNS_SETSERVER
;Exit Sub
	return
;End If
ENDIF39
;End If
ENDIF38
;DNS_SetServer DNS_SERVER1, DNS_SERVER2, DNS_SERVER3, DNS_SERVER4
	movlw	192
	banksel	DNSSET1
	movwf	DNSSET1,BANKED
	movlw	168
	movwf	DNSSET2,BANKED
	clrf	DNSSET3,BANKED
	movlw	250
	movwf	DNSSET4,BANKED
	banksel	0
	goto	DNS_SETSERVER

;********************************************************************************

;Source: WIZ_Stack.h (372)
FN_STACK_STARTADDRESS
;Waits for the link (up to 30 s), then DHCP when switched in, else (or when no DHCP server answers) the fixed
;address; then opens the servers. Returns 1 for a DHCP lease
;Stack_StartAddress = 0
	banksel	STACK_STARTADDRESS
	clrf	STACK_STARTADDRESS,BANKED
;Stack_LinkTenths = 0
	clrf	STACK_LINKTENTHS,BANKED
	clrf	STACK_LINKTENTHS_H,BANKED
;Repeat 300
	movlw	44
	banksel	SYSREPEATTEMP1
	movwf	SysRepeatTemp1,BANKED
	movlw	2
	movwf	SysRepeatTemp1_H,BANKED
SysRepeatLoop1
;If WIZ_LinkIsUp = 1 Then Exit Repeat
	banksel	0
	call	FN_WIZ_LINKISUP
	banksel	WIZ_LINKISUP
	decf	WIZ_LINKISUP,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If WIZ_LinkIsUp = 1 Then Exit Repeat
	bra	SysRepeatLoopEnd1
;If WIZ_LinkIsUp = 1 Then Exit Repeat
;Wait 100 ms
	movlw	100
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	banksel	0
	call	Delay_MS
;Stack_LinkTenths++
	banksel	STACK_LINKTENTHS
	incf	STACK_LINKTENTHS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STACK_LINKTENTHS_H,F,BANKED
;End Repeat
	banksel	SYSREPEATTEMP1
	decfsz	SysRepeatTemp1,F,BANKED
	bra	SysRepeatLoop1
	decfsz	SysRepeatTemp1_H,F,BANKED
	bra	SysRepeatLoop1
SysRepeatLoopEnd1
;ENC_LinkUp = WIZ_LinkIsUp
	banksel	0
	call	FN_WIZ_LINKISUP
	movff	WIZ_LINKISUP,ENC_LINKUP
;DHCP only with a link: without one no server can answer. When the link comes up later, Stack_Tick asks then
;If ENC_LinkUp = 1 Then
	banksel	ENC_LINKUP
	decf	ENC_LINKUP,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF34
;If DHCP_Start Then Stack_StartAddress = 1
	banksel	0
	call	FN_DHCP_START
	banksel	DHCP_START
	movf	DHCP_START,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF36
;If DHCP_Start Then Stack_StartAddress = 1
	movlw	1
	banksel	STACK_STARTADDRESS
	movwf	STACK_STARTADDRESS,BANKED
;If DHCP_Start Then Stack_StartAddress = 1
ENDIF36
;End If
ENDIF34
;If Stack_StartAddress = 0 Then IP_SetStatic
	banksel	STACK_STARTADDRESS
	movf	STACK_STARTADDRESS,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF35
;If Stack_StartAddress = 0 Then IP_SetStatic
	banksel	0
	call	IP_SETSTATIC
;If Stack_StartAddress = 0 Then IP_SetStatic
ENDIF35
;Stack_SetDnsServer
	banksel	0
	rcall	STACK_SETDNSSERVER
;WIZ_OpenServers
	goto	WIZ_OPENSERVERS

;********************************************************************************

;Source: WIZ_Stack.h (416)
FN_STACK_TICK
;Once a second: link changes (servers opened on link up, every socket closed on link down; a change counts only
;after 3 readings in a row, so one bad read does not close everything), the socket watchdog, MQTT.
;Returns STACK_TICK_LINK_UP or STACK_TICK_LINK_DOWN when the link changed
;Dim StackLink, WizTickSock As Byte
;Stack_Tick = STACK_TICK_NOTHING
	banksel	STACK_TICK
	clrf	STACK_TICK,BANKED
;The chip reset on its own (its MAC or IP address is gone): set it up again. Two checks in a row, so one misread
;register does not reset a working chip. The link then reads down for a while; the link-up below opens the
;servers again (and asks DHCP when there is no lease)
;If WIZ_SetupIntact = 1 Then
	banksel	0
	call	FN_WIZ_SETUPINTACT
	banksel	WIZ_SETUPINTACT
	decf	WIZ_SETUPINTACT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE40_1
;WIZ_LostCount = 0
	clrf	WIZ_LOSTCOUNT,BANKED
;Else
	bra	ENDIF40
ELSE40_1
;WIZ_LostCount++
	incf	WIZ_LOSTCOUNT,F,BANKED
;End If
ENDIF40
;If WIZ_LostCount >= 2 Then
	movlw	2
	subwf	WIZ_LOSTCOUNT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ENDIF41
;WIZ_LostCount = 0
	clrf	WIZ_LOSTCOUNT,BANKED
;Stack_EncResets++
	banksel	STACK_ENCRESETS
	incf	STACK_ENCRESETS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STACK_ENCRESETS_H,F,BANKED
;CONSOLE_Print "WIZnet chip reset found - set up again (" : CONSOLE_Number Stack_EncResets : CONSOLE_Print ")"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable87
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable87
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable87
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*40
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "WIZnet chip reset found - set up again (" : CONSOLE_Number Stack_EncResets : CONSOLE_Print ")"
	movff	STACK_ENCRESETS,CONVALUE
	movff	STACK_ENCRESETS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "WIZnet chip reset found - set up again (" : CONSOLE_Number Stack_EncResets : CONSOLE_Print ")"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable63
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable63
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable63
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;WIZ_SetUpAgain
	call	WIZ_SETUPAGAIN
;Stack_Tick = STACK_TICK_ENC_RESET
	movlw	3
	banksel	STACK_TICK
	movwf	STACK_TICK,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF41
;StackLink = WIZ_LinkIsUp
	banksel	0
	call	FN_WIZ_LINKISUP
	movff	WIZ_LINKISUP,STACKLINK
;If StackLink = ENC_LinkUp Then
	banksel	ENC_LINKUP
	movf	ENC_LINKUP,W,BANKED
	banksel	STACKLINK
	subwf	STACKLINK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE42_1
;WIZ_LinkCount = 0
	banksel	WIZ_LINKCOUNT
	clrf	WIZ_LINKCOUNT,BANKED
;Else
	bra	ENDIF42
ELSE42_1
;WIZ_LinkCount++
	banksel	WIZ_LINKCOUNT
	incf	WIZ_LINKCOUNT,F,BANKED
;If WIZ_LinkCount >= 3 Then
	movlw	3
	subwf	WIZ_LINKCOUNT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	ENDIF46
;WIZ_LinkCount = 0
	clrf	WIZ_LINKCOUNT,BANKED
;ENC_LinkUp = StackLink
	movff	STACKLINK,ENC_LINKUP
;If StackLink = 1 Then
	banksel	STACKLINK
	decf	STACKLINK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE49_1
;No lease (the link came up after the start-up wait, or DHCP failed): ask now, else the fixed address
;If DHCP_Bound = 0 Then
	movf	DHCP_BOUND,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF51
;If DHCP_Start = 0 Then IP_SetStatic
	banksel	0
	call	FN_DHCP_START
	banksel	DHCP_START
	movf	DHCP_START,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF58
;If DHCP_Start = 0 Then IP_SetStatic
	banksel	0
	call	IP_SETSTATIC
;If DHCP_Start = 0 Then IP_SetStatic
ENDIF58
;Stack_SetDnsServer
	banksel	0
	rcall	STACK_SETDNSSERVER
;End If
ENDIF51
;WIZ_OpenServers
	banksel	0
	call	WIZ_OPENSERVERS
;The chip reset is told once the link is back: the syslog server is not reachable before
;If Stack_EncResetReport = 1 Then
	banksel	STACK_ENCRESETREPORT
	decf	STACK_ENCRESETREPORT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF52
;If Syslog_Begin Then
	banksel	0
	rcall	FN_SYSLOG_BEGIN
	banksel	SYSLOG_BEGIN
	movf	SYSLOG_BEGIN,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF59
;Syslog_Text "WIZnet chip reset found and set up again, "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable88
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable88
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable88
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*42
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Number Stack_EncResets
	movff	STACK_ENCRESETS,SYSLOGVALUE
	movff	STACK_ENCRESETS_H,SYSLOGVALUE_H
	rcall	SYSLOG_NUMBER
;Syslog_Text " so far"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable65
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable65
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable65
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*7
	banksel	0
	call	SYSLOG_TEXT
;Syslog_End
	rcall	SYSLOG_END
;Stack_EncResetReport = 0
	banksel	STACK_ENCRESETREPORT
	clrf	STACK_ENCRESETREPORT,BANKED
;End If
ENDIF59
;End If
ENDIF52
;Stack_Tick = STACK_TICK_LINK_UP
	movlw	1
	banksel	STACK_TICK
	movwf	STACK_TICK,BANKED
;Else
	bra	ENDIF49
ELSE49_1
;For WizTickSock = 0 To 3
;Legacy method
	banksel	WIZTICKSOCK
	setf	WIZTICKSOCK,BANKED
SysForLoop2
	incf	WIZTICKSOCK,F,BANKED
;WIZ_Command WizTickSock, WIZ_CMD_CLOSE
	movff	WIZTICKSOCK,WIZCMDSOCK
	movlw	16
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_ResetSocket WizTickSock
	movff	WIZTICKSOCK,WIZRSSOCK
	call	WIZ_RESETSOCKET
;Next
	movlw	3
	banksel	WIZTICKSOCK
	subwf	WIZTICKSOCK,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop2
SysForLoopEnd2
;Stack_Tick = STACK_TICK_LINK_DOWN
	movlw	2
	banksel	STACK_TICK
	movwf	STACK_TICK,BANKED
;End If
ENDIF49
;End If
ENDIF46
;End If
ENDIF42
;SPI error flags found since the last report (WIZ_Driver.h; chips with the SPI1 module): at most one message a
;second, with the link up
;If ENC_LinkUp = 1 Then
	banksel	ENC_LINKUP
	decf	ENC_LINKUP,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF43
;If WIZ_SpiErrors <> Stack_SpiReported Then
	movff	WIZ_SPIERRORS,SysWORDTempA
	movff	WIZ_SPIERRORS_H,SysWORDTempA_H
	movff	STACK_SPIREPORTED,SysWORDTempB
	movff	STACK_SPIREPORTED_H,SysWORDTempB_H
	banksel	0
	rcall	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF47
;If Syslog_Begin Then
	rcall	FN_SYSLOG_BEGIN
	banksel	SYSLOG_BEGIN
	movf	SYSLOG_BEGIN,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF50
;Syslog_Text "SPI error flags 0x"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable89
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable89
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable89
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*18
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Text hex(WIZ_SpiFlags)
	movff	WIZ_SPIFLAGS,SYSVALTEMP
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysSYSLOGTEXTHandler_H,BANKED
	banksel	0
	call	SYSLOG_TEXT
;If (WIZ_SpiFlags And WIZ_SPIF_RXRE) <> 0 Then Syslog_Text " RXRE"
	movlw	1
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	rcall	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF54
;If (WIZ_SpiFlags And WIZ_SPIF_RXRE) <> 0 Then Syslog_Text " RXRE"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable90
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable90
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable90
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*5
	banksel	0
	call	SYSLOG_TEXT
;If (WIZ_SpiFlags And WIZ_SPIF_RXRE) <> 0 Then Syslog_Text " RXRE"
ENDIF54
;If (WIZ_SpiFlags And WIZ_SPIF_TXWE) <> 0 Then Syslog_Text " TXWE"
	movlw	2
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	rcall	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF55
;If (WIZ_SpiFlags And WIZ_SPIF_TXWE) <> 0 Then Syslog_Text " TXWE"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable91
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable91
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable91
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*5
	banksel	0
	call	SYSLOG_TEXT
;If (WIZ_SpiFlags And WIZ_SPIF_TXWE) <> 0 Then Syslog_Text " TXWE"
ENDIF55
;If (WIZ_SpiFlags And WIZ_SPIF_RXOIF) <> 0 Then Syslog_Text " RXOIF"
	movlw	4
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	rcall	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF56
;If (WIZ_SpiFlags And WIZ_SPIF_RXOIF) <> 0 Then Syslog_Text " RXOIF"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable92
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable92
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable92
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	call	SYSLOG_TEXT
;If (WIZ_SpiFlags And WIZ_SPIF_RXOIF) <> 0 Then Syslog_Text " RXOIF"
ENDIF56
;If (WIZ_SpiFlags And WIZ_SPIF_TXUIF) <> 0 Then Syslog_Text " TXUIF"
	movlw	8
	banksel	WIZ_SPIFLAGS
	andwf	WIZ_SPIFLAGS,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	rcall	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF57
;If (WIZ_SpiFlags And WIZ_SPIF_TXUIF) <> 0 Then Syslog_Text " TXUIF"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable93
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable93
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable93
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	call	SYSLOG_TEXT
;If (WIZ_SpiFlags And WIZ_SPIF_TXUIF) <> 0 Then Syslog_Text " TXUIF"
ENDIF57
;Syslog_Text ", "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable94
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable94
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable94
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*2
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Number WIZ_SpiErrors
	movff	WIZ_SPIERRORS,SYSLOGVALUE
	movff	WIZ_SPIERRORS_H,SYSLOGVALUE_H
	rcall	SYSLOG_NUMBER
;Syslog_Text " so far"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable65
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable65
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable65
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*7
	banksel	0
	call	SYSLOG_TEXT
;Syslog_End
	rcall	SYSLOG_END
;Stack_SpiReported = WIZ_SpiErrors
	movff	WIZ_SPIERRORS,STACK_SPIREPORTED
	movff	WIZ_SPIERRORS_H,STACK_SPIREPORTED_H
;End If
ENDIF50
;End If
ENDIF47
;End If
ENDIF43
;No socket may hang
;WIZ_Watchdog WIZ_SOCK_WEB
	banksel	WIZWDSOCK
	clrf	WIZWDSOCK,BANKED
	banksel	0
	call	WIZ_WATCHDOG
;WIZ_Watchdog WIZ_SOCK_WEB2
	movlw	3
	banksel	WIZWDSOCK
	movwf	WIZWDSOCK,BANKED
	banksel	0
	call	WIZ_WATCHDOG
;WIZ_Watchdog WIZ_SOCK_CLIENT
	movlw	1
	banksel	WIZWDSOCK
	movwf	WIZWDSOCK,BANKED
	banksel	0
	call	WIZ_WATCHDOG
;MQTT_Tick
	call	MQTT_TICK
;Stack_DhcpEvent = DHCP_Tick
	call	FN_DHCP_TICK
	movff	DHCP_TICK,STACK_DHCPEVENT
;Lease lost: ask again, else the fixed address
;If Stack_DhcpEvent = DHCP_TICK_EXPIRED Then
	movlw	3
	banksel	STACK_DHCPEVENT
	subwf	STACK_DHCPEVENT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF44
;If DHCP_Start = 0 Then IP_SetStatic
	banksel	0
	call	FN_DHCP_START
	banksel	DHCP_START
	movf	DHCP_START,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF48
;If DHCP_Start = 0 Then IP_SetStatic
	banksel	0
	call	IP_SETSTATIC
;If DHCP_Start = 0 Then IP_SetStatic
ENDIF48
;End If
ENDIF44
;A new or renewed lease can name another DNS server
;If Stack_DhcpEvent <> DHCP_TICK_NOTHING Then Stack_SetDnsServer
	banksel	STACK_DHCPEVENT
	movf	STACK_DHCPEVENT,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF45
;If Stack_DhcpEvent <> DHCP_TICK_NOTHING Then Stack_SetDnsServer
	banksel	0
	rcall	STACK_SETDNSSERVER
;If Stack_DhcpEvent <> DHCP_TICK_NOTHING Then Stack_SetDnsServer
ENDIF45
	banksel	0
	return

;********************************************************************************

;Source: system.h (4411)
SYSCOMPEQUAL
;Dim SysByteTempA, SysByteTempB, SysByteTempX as byte
;setf SysByteTempX
	setf	SYSBYTETEMPX,ACCESS
;movf SysByteTempB, W
	movf	SYSBYTETEMPB, W,ACCESS
;cpfseq SysByteTempA
	cpfseq	SYSBYTETEMPA,ACCESS
;clrf SysByteTempX
	clrf	SYSBYTETEMPX,ACCESS
	return

;********************************************************************************

;Source: system.h (4437)
SYSCOMPEQUAL16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX,ACCESS
;Test low, exit if false
;movf SysWordTempB, W
	movf	SYSWORDTEMPB, W,ACCESS
;cpfseq SysWordTempA
	cpfseq	SYSWORDTEMPA,ACCESS
;return
	return
;Test high, exit if false
;movf SysWordTempB_H, W
	movf	SYSWORDTEMPB_H, W,ACCESS
;cpfseq SysWordTempA_H
	cpfseq	SYSWORDTEMPA_H,ACCESS
;return
	return
;setf SysByteTempX
	setf	SYSBYTETEMPX,ACCESS
	return

;********************************************************************************

;Source: system.h (4491)
SYSCOMPEQUAL32
;dim SysLongTempA as long
;dim SysLongTempB as long
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX,ACCESS
;Test low, exit if false
;movf SysLongTempB, W
	movf	SYSLONGTEMPB, W,ACCESS
;cpfseq SysLongTempA
	cpfseq	SYSLONGTEMPA,ACCESS
;return
	return
;Test high, exit if false
;movf SysLongTempB_H, W
	movf	SYSLONGTEMPB_H, W,ACCESS
;cpfseq SysLongTempA_H
	cpfseq	SYSLONGTEMPA_H,ACCESS
;return
	return
;Test upper, exit if false
;movf SysLongTempB_U, W
	movf	SYSLONGTEMPB_U, W,ACCESS
;cpfseq SysLongTempA_U
	cpfseq	SYSLONGTEMPA_U,ACCESS
;return
	return
;Test exp, exit if false
;movf SysLongTempB_E, W
	movf	SYSLONGTEMPB_E, W,ACCESS
;cpfseq SysLongTempA_E
	cpfseq	SYSLONGTEMPA_E,ACCESS
;return
	return
;setf SysByteTempX
	setf	SYSBYTETEMPX,ACCESS
	return

;********************************************************************************

;Source: system.h (4801)
SYSCOMPLESSTHAN
;Dim SysByteTempA, SysByteTempB, SysByteTempX as byte
;setf SysByteTempX
	setf	SYSBYTETEMPX,ACCESS
;movf SysByteTempB, W
	movf	SYSBYTETEMPB, W,ACCESS
;cpfslt SysByteTempA
	cpfslt	SYSBYTETEMPA,ACCESS
;clrf SysByteTempX
	clrf	SYSBYTETEMPX,ACCESS
	return

;********************************************************************************

;Source: system.h (4831)
SYSCOMPLESSTHAN16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX,ACCESS
;Test High, exit if more
;movf SysWordTempA_H,W
	movf	SYSWORDTEMPA_H,W,ACCESS
;subwf SysWordTempB_H,W
	subwf	SYSWORDTEMPB_H,W,ACCESS
;btfss STATUS,C
	btfss	STATUS,C,ACCESS
;return
	return
;Test high, exit true if less
;movf SysWordTempB_H,W
	movf	SYSWORDTEMPB_H,W,ACCESS
;subwf SysWordTempA_H,W
	subwf	SYSWORDTEMPA_H,W,ACCESS
;bnc SCLT16True
	bnc	SCLT16TRUE
;Test Low, exit if more or equal
;movf SysWordTempB,W
	movf	SYSWORDTEMPB,W,ACCESS
;subwf SysWordTempA,W
	subwf	SYSWORDTEMPA,W,ACCESS
;btfsc STATUS,C
	btfsc	STATUS,C,ACCESS
;return
	return
SCLT16TRUE
;comf SysByteTempX,F
	comf	SYSBYTETEMPX,F,ACCESS
	return

;********************************************************************************

;Source: system.h (4889)
SYSCOMPLESSTHAN32
;dim SysLongTempA as long
;dim SysLongTempB as long
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX,ACCESS
;Test Exp, exit if more
;movf SysLongTempA_E,W
	movf	SYSLONGTEMPA_E,W,ACCESS
;subwf SysLongTempB_E,W
	subwf	SYSLONGTEMPB_E,W,ACCESS
;btfss STATUS,C
	btfss	STATUS,C,ACCESS
;return
	return
;If not more and not zero, is less
;bnz SCLT32True
	bnz	SCLT32TRUE
;Test Upper, exit if more
;movf SysLongTempA_U,W
	movf	SYSLONGTEMPA_U,W,ACCESS
;subwf SysLongTempB_U,W
	subwf	SYSLONGTEMPB_U,W,ACCESS
;btfss STATUS,C
	btfss	STATUS,C,ACCESS
;return
	return
;If not more and not zero, is less
;bnz SCLT32True
	bnz	SCLT32TRUE
;Test High, exit if more
;movf SysLongTempA_H,W
	movf	SYSLONGTEMPA_H,W,ACCESS
;subwf SysLongTempB_H,W
	subwf	SYSLONGTEMPB_H,W,ACCESS
;btfss STATUS,C
	btfss	STATUS,C,ACCESS
;return
	return
;If not more and not zero, is less
;bnz SCLT32True
	bnz	SCLT32TRUE
;Test Low, exit if more or equal
;movf SysLongTempB,W
	movf	SYSLONGTEMPB,W,ACCESS
;subwf SysLongTempA,W
	subwf	SYSLONGTEMPA,W,ACCESS
;btfsc STATUS,C
	btfsc	STATUS,C,ACCESS
;return
	return
SCLT32TRUE
;comf SysByteTempX,F
	comf	SYSBYTETEMPX,F,ACCESS
	return

;********************************************************************************

;Source: system.h (1853)
SYSCOPYSTRING
;Dim SysCalcTempA As Byte
;Dim SysStringLength As Byte
;Get and copy length for ChipFamily 16 support
;movff INDF0, SysCalcTempA
	movff	INDF0, SYSCALCTEMPA
;movff SysCalcTempA, INDF1
	movff	SYSCALCTEMPA, INDF1
;goto SysCopyStringCheck
	bra	SYSCOPYSTRINGCHECK
;When appending, add length to counter
SYSCOPYSTRINGPART
;movf INDF0, W
	movf	INDF0, W,ACCESS
;movwf SysCalcTempA
	movwf	SYSCALCTEMPA,ACCESS
;addwf SysStringLength, F
	addwf	SYSSTRINGLENGTH, F,ACCESS
SYSCOPYSTRINGCHECK
;Exit if length = 0
;movf SysCalcTempA,F
	movf	SYSCALCTEMPA,F,ACCESS
;btfsc STATUS,Z
	btfsc	STATUS,Z,ACCESS
;return
	return
SYSSTRINGCOPY
;Copy character
;movff PREINC0, PREINC1
	movff	PREINC0, PREINC1
;decfsz SysCalcTempA, F
	decfsz	SYSCALCTEMPA, F,ACCESS
;goto SysStringCopy
	bra	SYSSTRINGCOPY
	return

;********************************************************************************

;Source: system.h (3737)
SYSDIVSUB
;dim SysByteTempA as byte
;dim SysByteTempB as byte
;dim SysByteTempX as byte
;Check for div/0
;movf SysByteTempB, F
	movf	SYSBYTETEMPB, F,ACCESS
;btfsc STATUS, Z
	btfsc	STATUS, Z,ACCESS
;return
	return
;Main calc routine
;SysByteTempX = 0
	clrf	SYSBYTETEMPX,ACCESS
;SysDivLoop = 8
	movlw	8
	movwf	SYSDIVLOOP,ACCESS
SYSDIV8START
;bcf STATUS, C
	bcf	STATUS, C,ACCESS
;rlf SysByteTempA, F
	rlcf	SYSBYTETEMPA, F,ACCESS
;rlf SysByteTempX, F
	rlcf	SYSBYTETEMPX, F,ACCESS
;movf SysByteTempB, W
	movf	SYSBYTETEMPB, W,ACCESS
;subwf SysByteTempX, F
	subwf	SYSBYTETEMPX, F,ACCESS
;bsf SysByteTempA, 0
	bsf	SYSBYTETEMPA, 0,ACCESS
;btfsc STATUS, C
	btfsc	STATUS, C,ACCESS
;goto Div8NotNeg
	bra	DIV8NOTNEG
;bcf SysByteTempA, 0
	bcf	SYSBYTETEMPA, 0,ACCESS
;movf SysByteTempB, W
	movf	SYSBYTETEMPB, W,ACCESS
;addwf SysByteTempX, F
	addwf	SYSBYTETEMPX, F,ACCESS
DIV8NOTNEG
;decfsz SysDivLoop, F
	decfsz	SYSDIVLOOP, F,ACCESS
;goto SysDiv8Start
	bra	SYSDIV8START
	return

;********************************************************************************

;Source: system.h (3805)
SYSDIVSUB16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysWordTempX as word
;dim SysDivMultA as word
;dim SysDivMultB as word
;dim SysDivMultX as word
;SysDivMultA = SysWordTempA
	movff	SYSWORDTEMPA,SYSDIVMULTA
	movff	SYSWORDTEMPA_H,SYSDIVMULTA_H
;SysDivMultB = SysWordTempB
	movff	SYSWORDTEMPB,SYSDIVMULTB
	movff	SYSWORDTEMPB_H,SYSDIVMULTB_H
;SysDivMultX = 0
	clrf	SYSDIVMULTX,ACCESS
	clrf	SYSDIVMULTX_H,ACCESS
;Avoid division by zero
;if SysDivMultB = 0 then
	movff	SYSDIVMULTB,SysWORDTempA
	movff	SYSDIVMULTB_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	rcall	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF369
;SysWordTempA = 0
	clrf	SYSWORDTEMPA,ACCESS
	clrf	SYSWORDTEMPA_H,ACCESS
;exit sub
	return
;end if
ENDIF369
;Main calc routine
;SysDivLoop = 16
	movlw	16
	movwf	SYSDIVLOOP,ACCESS
SYSDIV16START
;set C off
	bcf	STATUS,C,ACCESS
;Rotate SysDivMultA Left
	rlcf	SYSDIVMULTA,F,ACCESS
	rlcf	SYSDIVMULTA_H,F,ACCESS
;Rotate SysDivMultX Left
	rlcf	SYSDIVMULTX,F,ACCESS
	rlcf	SYSDIVMULTX_H,F,ACCESS
;SysDivMultX = SysDivMultX - SysDivMultB
	movf	SYSDIVMULTB,W,ACCESS
	subwf	SYSDIVMULTX,F,ACCESS
	movf	SYSDIVMULTB_H,W,ACCESS
	subwfb	SYSDIVMULTX_H,F,ACCESS
;Set SysDivMultA.0 On
	bsf	SYSDIVMULTA,0,ACCESS
;If C Off Then
	btfsc	STATUS,C,ACCESS
	bra	ENDIF370
;Set SysDivMultA.0 Off
	bcf	SYSDIVMULTA,0,ACCESS
;SysDivMultX = SysDivMultX + SysDivMultB
	movf	SYSDIVMULTB,W,ACCESS
	addwf	SYSDIVMULTX,F,ACCESS
	movf	SYSDIVMULTB_H,W,ACCESS
	addwfc	SYSDIVMULTX_H,F,ACCESS
;End If
ENDIF370
;decfsz SysDivLoop, F
	decfsz	SYSDIVLOOP, F,ACCESS
;goto SysDiv16Start
	bra	SYSDIV16START
;SysWordTempA = SysDivMultA
	movff	SYSDIVMULTA,SYSWORDTEMPA
	movff	SYSDIVMULTA_H,SYSWORDTEMPA_H
;SysWordTempX = SysDivMultX
	movff	SYSDIVMULTX,SYSWORDTEMPX
	movff	SYSDIVMULTX_H,SYSWORDTEMPX_H
	return

;********************************************************************************

;Source: system.h (3881)
SYSDIVSUB32
;dim SysLongTempA as long
;dim SysLongTempB as long
;dim SysLongTempX as long
;#ifdef PIC
;dim SysLongDivMultA as long
;dim SysLongDivMultB as long
;dim SysLongDivMultX as long
;#endif
;SysLongDivMultA = SysLongTempA
	movff	SYSLONGTEMPA,SYSLONGDIVMULTA
	movff	SYSLONGTEMPA_H,SYSLONGDIVMULTA_H
	movff	SYSLONGTEMPA_U,SYSLONGDIVMULTA_U
	movff	SYSLONGTEMPA_E,SYSLONGDIVMULTA_E
;SysLongDivMultB = SysLongTempB
	movff	SYSLONGTEMPB,SYSLONGDIVMULTB
	movff	SYSLONGTEMPB_H,SYSLONGDIVMULTB_H
	movff	SYSLONGTEMPB_U,SYSLONGDIVMULTB_U
	movff	SYSLONGTEMPB_E,SYSLONGDIVMULTB_E
;SysLongDivMultX = 0
	banksel	SYSLONGDIVMULTX
	clrf	SYSLONGDIVMULTX,BANKED
	clrf	SYSLONGDIVMULTX_H,BANKED
	clrf	SYSLONGDIVMULTX_U,BANKED
	clrf	SYSLONGDIVMULTX_E,BANKED
;Avoid division by zero
;if SysLongDivMultB = 0 then
	movff	SYSLONGDIVMULTB,SysLONGTempA
	movff	SYSLONGDIVMULTB_H,SysLONGTempA_H
	movff	SYSLONGDIVMULTB_U,SysLONGTempA_U
	movff	SYSLONGDIVMULTB_E,SysLONGTempA_E
	clrf	SysLONGTempB,ACCESS
	clrf	SysLONGTempB_H,ACCESS
	clrf	SysLONGTempB_U,ACCESS
	clrf	SysLONGTempB_E,ACCESS
	banksel	0
	rcall	SYSCOMPEQUAL32
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF371
;SysLongTempA = 0
	clrf	SYSLONGTEMPA,ACCESS
	clrf	SYSLONGTEMPA_H,ACCESS
	clrf	SYSLONGTEMPA_U,ACCESS
	clrf	SYSLONGTEMPA_E,ACCESS
;exit sub
	return
;end if
ENDIF371
;Main calc routine
;SysDivLoop = 32
	movlw	32
	movwf	SYSDIVLOOP,ACCESS
SYSDIV32START
;set C off
	bcf	STATUS,C,ACCESS
;Rotate SysLongDivMultA Left
	banksel	SYSLONGDIVMULTA
	rlcf	SYSLONGDIVMULTA,F,BANKED
	rlcf	SYSLONGDIVMULTA_H,F,BANKED
	rlcf	SYSLONGDIVMULTA_U,F,BANKED
	rlcf	SYSLONGDIVMULTA_E,F,BANKED
;Rotate SysLongDivMultX Left
	rlcf	SYSLONGDIVMULTX,F,BANKED
	rlcf	SYSLONGDIVMULTX_H,F,BANKED
	rlcf	SYSLONGDIVMULTX_U,F,BANKED
	rlcf	SYSLONGDIVMULTX_E,F,BANKED
;SysLongDivMultX = SysLongDivMultX - SysLongDivMultB
	movf	SYSLONGDIVMULTB,W,BANKED
	subwf	SYSLONGDIVMULTX,F,BANKED
	movf	SYSLONGDIVMULTB_H,W,BANKED
	subwfb	SYSLONGDIVMULTX_H,F,BANKED
	movf	SYSLONGDIVMULTB_U,W,BANKED
	subwfb	SYSLONGDIVMULTX_U,F,BANKED
	movf	SYSLONGDIVMULTB_E,W,BANKED
	subwfb	SYSLONGDIVMULTX_E,F,BANKED
;Set SysLongDivMultA.0 On
	bsf	SYSLONGDIVMULTA,0,BANKED
;If C Off Then
	btfsc	STATUS,C,ACCESS
	bra	ENDIF372
;Set SysLongDivMultA.0 Off
	bcf	SYSLONGDIVMULTA,0,BANKED
;SysLongDivMultX = SysLongDivMultX + SysLongDivMultB
	movf	SYSLONGDIVMULTB,W,BANKED
	addwf	SYSLONGDIVMULTX,F,BANKED
	movf	SYSLONGDIVMULTB_H,W,BANKED
	addwfc	SYSLONGDIVMULTX_H,F,BANKED
	movf	SYSLONGDIVMULTB_U,W,BANKED
	addwfc	SYSLONGDIVMULTX_U,F,BANKED
	movf	SYSLONGDIVMULTB_E,W,BANKED
	addwfc	SYSLONGDIVMULTX_E,F,BANKED
;End If
ENDIF372
;decfsz SysDivLoop, F
	decfsz	SYSDIVLOOP, F,ACCESS
;goto SysDiv32Start
	bra	SYSDIV32START
;SysLongTempA = SysLongDivMultA
	movff	SYSLONGDIVMULTA,SYSLONGTEMPA
	movff	SYSLONGDIVMULTA_H,SYSLONGTEMPA_H
	movff	SYSLONGDIVMULTA_U,SYSLONGTEMPA_U
	movff	SYSLONGDIVMULTA_E,SYSLONGTEMPA_E
;SysLongTempX = SysLongDivMultX
	movff	SYSLONGDIVMULTX,SYSLONGTEMPX
	movff	SYSLONGDIVMULTX_H,SYSLONGTEMPX_H
	movff	SYSLONGDIVMULTX_U,SYSLONGTEMPX_U
	movff	SYSLONGDIVMULTX_E,SYSLONGTEMPX_E
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (128)
FN_SYSLOG_BEGIN
;Find the server's MAC and start a message. Returns 0 when the server does not answer ARP
;Syslog_Begin = 0
	banksel	SYSLOG_BEGIN
	clrf	SYSLOG_BEGIN,BANKED
;Syslog_Slot = ARP_Resolve(SYSLOG_IP1, SYSLOG_IP2, SYSLOG_IP3, SYSLOG_IP4)
	movlw	192
	movwf	WIZARIP1,BANKED
	movlw	168
	movwf	WIZARIP2,BANKED
	clrf	WIZARIP3,BANKED
	movlw	245
	movwf	WIZARIP4,BANKED
	banksel	0
	call	FN_ARP_RESOLVE
	movff	ARP_RESOLVE,SYSLOG_SLOT
;If Syslog_Slot = ARP_NOT_FOUND Then
	banksel	SYSLOG_SLOT
	incf	SYSLOG_SLOT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF351
;Stat_SyslogNoServer++
	incf	STAT_SYSLOGNOSERVER,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SYSLOGNOSERVER_H,F,BANKED
;Exit Function
	banksel	0
	return
;End If
ENDIF351
;Syslog_Pos = UDP_DATA
	movlw	42
	movwf	SYSLOG_POS,BANKED
	clrf	SYSLOG_POS_H,BANKED
;Syslog_Text "<"
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable154
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable154
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable154
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Number SYSLOG_PRIORITY
	movlw	134
	banksel	SYSLOGVALUE
	movwf	SYSLOGVALUE,BANKED
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	rcall	SYSLOG_NUMBER
;Syslog_Text ">"
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable155
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable155
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable155
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Text DHCP_HOSTNAME
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable76
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable76
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable76
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*9
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Text ": "
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable156
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable156
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable156
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*2
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Begin = 1
	movlw	1
	banksel	SYSLOG_BEGIN
	movwf	SYSLOG_BEGIN,BANKED
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (196)
SYSLOG_BUILT
;Add SyslogBuiltCount characters of the build time from position SyslogBuiltFrom
;Dim SyslogBuiltIndex As Byte
;For SyslogBuiltIndex = 1 To SyslogBuiltCount
;Legacy method
	banksel	SYSLOGBUILTINDEX
	clrf	SYSLOGBUILTINDEX,BANKED
	movlw	1
	subwf	SYSLOGBUILTCOUNT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd37
SysForLoop37
	incf	SYSLOGBUILTINDEX,F,BANKED
;If Syslog_Pos < ETH_BUFFER_SIZE Then
	movff	SYSLOG_POS,SysWORDTempA
	movff	SYSLOG_POS_H,SysWORDTempA_H
	movlw	88
	movwf	SysWORDTempB,ACCESS
	movlw	2
	movwf	SysWORDTempB_H,ACCESS
	banksel	0
	rcall	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF474
;EthFrame(Syslog_Pos) = Syslog_BuildTime(SyslogBuiltFrom)
	lfsr	0,SYSLOG_BUILDTIME
	banksel	SYSLOGBUILTFROM
	movf	SYSLOGBUILTFROM,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	movff	SysArrayTemp1,SysArrayTemp2
	lfsr	0,ETHFRAME
	movf	SYSLOG_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	SYSLOG_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp2,POSTINC0
;Syslog_Pos++
	incf	SYSLOG_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SYSLOG_POS_H,F,BANKED
;End If
ENDIF474
;SyslogBuiltFrom++
	banksel	SYSLOGBUILTFROM
	incf	SYSLOGBUILTFROM,F,BANKED
;Next
	movf	SYSLOGBUILTCOUNT,W,BANKED
	subwf	SYSLOGBUILTINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop37
SysForLoopEnd37
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (270)
SYSLOG_END
;If UDP_Send(Syslog_Slot, SYSLOG_PORT, SYSLOG_PORT, Syslog_Pos - UDP_DATA) Then
	movff	SYSLOG_SLOT,WIZSDSLOT
	movlw	2
	banksel	WIZSDSRCPORT
	movwf	WIZSDSRCPORT,BANKED
	movwf	WIZSDSRCPORT_H,BANKED
	movlw	2
	movwf	WIZSDDSTPORT,BANKED
	movwf	WIZSDDSTPORT_H,BANKED
	movlw	42
	banksel	SYSLOG_POS
	subwf	SYSLOG_POS,W,BANKED
	banksel	WIZSDLENGTH
	movwf	WIZSDLENGTH,BANKED
	movlw	0
	banksel	SYSLOG_POS_H
	subwfb	SYSLOG_POS_H,W,BANKED
	banksel	WIZSDLENGTH_H
	movwf	WIZSDLENGTH_H,BANKED
	banksel	0
	call	FN_UDP_SEND
	banksel	UDP_SEND
	movf	UDP_SEND,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF360
;Stat_SyslogSent++
	incf	STAT_SYSLOGSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_SYSLOGSENT_H,F,BANKED
;End If
ENDIF360
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (178)
SYSLOG_HEX
;Add the byte as two hex digits
;Dim SyslogNibble As Byte
;SyslogNibble = SyslogHexValue / 16
	movff	SYSLOGHEXVALUE,SysBYTETempA
	movlw	16
	movwf	SysBYTETempB,ACCESS
	rcall	SYSDIVSUB
	movff	SysBYTETempA,SYSLOGNIBBLE
;Syslog_HexDigit
	rcall	SYSLOG_HEXDIGIT
;SyslogNibble = SyslogHexValue And 0x0F
	movlw	15
	banksel	SYSLOGHEXVALUE
	andwf	SYSLOGHEXVALUE,W,BANKED
	movwf	SYSLOGNIBBLE,BANKED
;Syslog_HexDigit
	banksel	0
	bra	SYSLOG_HEXDIGIT

;********************************************************************************

;Source: ENC28J60_Syslog.h (187)
SYSLOG_HEXDIGIT
;Add SyslogNibble (0-15) as one hex digit
;If SyslogNibble > 9 Then SyslogNibble = SyslogNibble + 7
	banksel	SYSLOGNIBBLE
	movf	SYSLOGNIBBLE,W,BANKED
	sublw	9
	btfsc	STATUS, C,ACCESS
	bra	ENDIF471
;If SyslogNibble > 9 Then SyslogNibble = SyslogNibble + 7
	movlw	7
	addwf	SYSLOGNIBBLE,F,BANKED
;If SyslogNibble > 9 Then SyslogNibble = SyslogNibble + 7
ENDIF471
;If Syslog_Pos < ETH_BUFFER_SIZE Then
	movff	SYSLOG_POS,SysWORDTempA
	movff	SYSLOG_POS_H,SysWORDTempA_H
	movlw	88
	movwf	SysWORDTempB,ACCESS
	movlw	2
	movwf	SysWORDTempB_H,ACCESS
	banksel	0
	rcall	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF472
;EthFrame(Syslog_Pos) = SyslogNibble + 48
	lfsr	0,ETHFRAME
	banksel	SYSLOG_POS
	movf	SYSLOG_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	SYSLOG_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movlw	48
	addwf	SYSLOGNIBBLE,W,BANKED
	movwf	INDF0,ACCESS
;Syslog_Pos++
	incf	SYSLOG_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SYSLOG_POS_H,F,BANKED
;End If
ENDIF472
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (85)
SYSLOG_INIT
;RAM is not cleared at reset
;Stat_SyslogSent = 0
	banksel	STAT_SYSLOGSENT
	clrf	STAT_SYSLOGSENT,BANKED
	clrf	STAT_SYSLOGSENT_H,BANKED
;Stat_SyslogNoServer = 0
	clrf	STAT_SYSLOGNOSERVER,BANKED
	clrf	STAT_SYSLOGNOSERVER_H,BANKED
;Why the chip restarted, from its reset flags. Each test that matches overrides the one before, so the last (power-on)
;wins: a power-on also clears the brown-out flag. The flags are then set back, so the next reset reads true
;Syslog_ResetCause = SYSLOG_RESET_OTHER
	clrf	SYSLOG_RESETCAUSE,BANKED
;PCON0 (18F47Q43, 16F18877): 0 marks the reset, STKOVF / STKUNF 1. Neither flag set: PCON1 (memory violation)
;If NRMCLR = 0 Then Syslog_ResetCause = SYSLOG_RESET_MCLR
	btfsc	PCON0,NRMCLR,ACCESS
	bra	ENDIF343
;If NRMCLR = 0 Then Syslog_ResetCause = SYSLOG_RESET_MCLR
	movlw	1
	movwf	SYSLOG_RESETCAUSE,BANKED
;If NRMCLR = 0 Then Syslog_ResetCause = SYSLOG_RESET_MCLR
ENDIF343
;If NRI = 0 Then Syslog_ResetCause = SYSLOG_RESET_SOFTWARE
	btfsc	PCON0,NRI,ACCESS
	bra	ENDIF344
;If NRI = 0 Then Syslog_ResetCause = SYSLOG_RESET_SOFTWARE
	movlw	2
	movwf	SYSLOG_RESETCAUSE,BANKED
;If NRI = 0 Then Syslog_ResetCause = SYSLOG_RESET_SOFTWARE
ENDIF344
;If NRWDT = 0 Then Syslog_ResetCause = SYSLOG_RESET_WATCHDOG
	btfsc	PCON0,NRWDT,ACCESS
	bra	ENDIF345
;If NRWDT = 0 Then Syslog_ResetCause = SYSLOG_RESET_WATCHDOG
	movlw	3
	movwf	SYSLOG_RESETCAUSE,BANKED
;If NRWDT = 0 Then Syslog_ResetCause = SYSLOG_RESET_WATCHDOG
ENDIF345
;If NWDTWV = 0 Then Syslog_ResetCause = SYSLOG_RESET_WATCHDOG
	btfsc	PCON0,NWDTWV,ACCESS
	bra	ENDIF346
;If NWDTWV = 0 Then Syslog_ResetCause = SYSLOG_RESET_WATCHDOG
	movlw	3
	movwf	SYSLOG_RESETCAUSE,BANKED
;If NWDTWV = 0 Then Syslog_ResetCause = SYSLOG_RESET_WATCHDOG
ENDIF346
;If STKUNF = 1 Then Syslog_ResetCause = SYSLOG_RESET_STACK
	btfss	PCON0,STKUNF,ACCESS
	bra	ENDIF347
;If STKUNF = 1 Then Syslog_ResetCause = SYSLOG_RESET_STACK
	movlw	4
	movwf	SYSLOG_RESETCAUSE,BANKED
;If STKUNF = 1 Then Syslog_ResetCause = SYSLOG_RESET_STACK
ENDIF347
;If STKOVF = 1 Then Syslog_ResetCause = SYSLOG_RESET_STACK
	btfss	PCON0,STKOVF,ACCESS
	bra	ENDIF348
;If STKOVF = 1 Then Syslog_ResetCause = SYSLOG_RESET_STACK
	movlw	4
	movwf	SYSLOG_RESETCAUSE,BANKED
;If STKOVF = 1 Then Syslog_ResetCause = SYSLOG_RESET_STACK
ENDIF348
;If NBOR = 0 Then Syslog_ResetCause = SYSLOG_RESET_BROWNOUT
	btfsc	PCON0,NBOR,ACCESS
	bra	ENDIF349
;If NBOR = 0 Then Syslog_ResetCause = SYSLOG_RESET_BROWNOUT
	movlw	5
	movwf	SYSLOG_RESETCAUSE,BANKED
;If NBOR = 0 Then Syslog_ResetCause = SYSLOG_RESET_BROWNOUT
ENDIF349
;If NPOR = 0 Then Syslog_ResetCause = SYSLOG_RESET_POWER
	btfsc	PCON0,NPOR,ACCESS
	bra	ENDIF350
;If NPOR = 0 Then Syslog_ResetCause = SYSLOG_RESET_POWER
	movlw	6
	movwf	SYSLOG_RESETCAUSE,BANKED
;If NPOR = 0 Then Syslog_ResetCause = SYSLOG_RESET_POWER
ENDIF350
;PCON0 = 0x3F
	movlw	63
	movwf	PCON0,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (158)
SYSLOG_NUMBER
;Add the value in decimal, no leading zeros
;Dim SyslogDigit, SyslogStarted As Byte
;Dim SyslogDivisor As Word
;SyslogStarted = 0
	banksel	SYSLOGSTARTED
	clrf	SYSLOGSTARTED,BANKED
;SyslogDivisor = 10000
	movlw	16
	movwf	SYSLOGDIVISOR,BANKED
	movlw	39
	movwf	SYSLOGDIVISOR_H,BANKED
;Do While SyslogDivisor > 0
SysDoLoop_S20
	movff	syslogdivisor,SysWORDTempB
	movff	syslogdivisor_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	rcall	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E20
;SyslogDigit = SyslogValue / SyslogDivisor
	movff	SYSLOGVALUE,SysWORDTempA
	movff	SYSLOGVALUE_H,SysWORDTempA_H
	movff	SYSLOGDIVISOR,SysWORDTempB
	movff	SYSLOGDIVISOR_H,SysWORDTempB_H
	rcall	SYSDIVSUB16
	movff	SysWORDTempA,SYSLOGDIGIT
;SyslogValue = SyslogValue - SyslogDigit * SyslogDivisor
	movff	SYSLOGDIGIT,SysWORDTempA
	clrf	SysWORDTempA_H,ACCESS
	movff	SYSLOGDIVISOR,SysWORDTempB
	movff	SYSLOGDIVISOR_H,SysWORDTempB_H
	rcall	SYSMULTSUB16
	movf	SysWORDTempX,W,ACCESS
	banksel	SYSLOGVALUE
	subwf	SYSLOGVALUE,F,BANKED
	movf	SysWORDTempX_H,W,ACCESS
	subwfb	SYSLOGVALUE_H,F,BANKED
;If SyslogDigit <> 0 Or SyslogStarted = 1 Or SyslogDivisor = 1 Then
	movff	SYSLOGDIGIT,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	rcall	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	movff	SysByteTempX,SysTemp3
	movff	SYSLOGSTARTED,SysBYTETempA
	movlw	1
	movwf	SysBYTETempB,ACCESS
	rcall	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp4
	movff	SYSLOGDIVISOR,SysWORDTempA
	movff	SYSLOGDIVISOR_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	rcall	SYSCOMPEQUAL16
	banksel	SYSTEMP3
	movf	SysTemp3,W,BANKED
	iorwf	SysTemp4,W,BANKED
	movwf	SysTemp1,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp3,BANKED
	btfss	SysTemp3,0,BANKED
	bra	ENDIF355
;If Syslog_Pos < ETH_BUFFER_SIZE Then
	movff	SYSLOG_POS,SysWORDTempA
	movff	SYSLOG_POS_H,SysWORDTempA_H
	movlw	88
	movwf	SysWORDTempB,ACCESS
	movlw	2
	movwf	SysWORDTempB_H,ACCESS
	banksel	0
	rcall	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF356
;EthFrame(Syslog_Pos) = SyslogDigit + 48
	lfsr	0,ETHFRAME
	banksel	SYSLOG_POS
	movf	SYSLOG_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	SYSLOG_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movlw	48
	addwf	SYSLOGDIGIT,W,BANKED
	movwf	INDF0,ACCESS
;Syslog_Pos++
	incf	SYSLOG_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SYSLOG_POS_H,F,BANKED
;End If
ENDIF356
;SyslogStarted = 1
	movlw	1
	banksel	SYSLOGSTARTED
	movwf	SYSLOGSTARTED,BANKED
;End If
ENDIF355
;SyslogDivisor = SyslogDivisor / 10
	movff	SYSLOGDIVISOR,SysWORDTempA
	movff	SYSLOGDIVISOR_H,SysWORDTempA_H
	movlw	10
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	rcall	SYSDIVSUB16
	movff	SysWORDTempA,SYSLOGDIVISOR
	movff	SysWORDTempA_H,SYSLOGDIVISOR_H
;Loop
	bra	SysDoLoop_S20
SysDoLoop_E20
	return

;********************************************************************************

;Source: ENC28J60_Syslog.h (280)
SYSLOG_PRINTSTATS
;CONSOLE_Print "Syslog sent " : CONSOLE_Number Stat_SyslogSent
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable176
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable176
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable176
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "Syslog sent " : CONSOLE_Number Stat_SyslogSent
	movff	STAT_SYSLOGSENT,CONVALUE
	movff	STAT_SYSLOGSENT_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "  no server " : CONSOLE_Number Stat_SyslogNoServer
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable177
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable177
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable177
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*12
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  no server " : CONSOLE_Number Stat_SyslogNoServer
	movff	STAT_SYSLOGNOSERVER,CONVALUE
	movff	STAT_SYSLOGNOSERVER_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	goto	CONSOLE_CRLF

;********************************************************************************

;Source: ENC28J60_Syslog.h (208)
SYSLOG_SENDSTART
;The start-up message, sent once after Stack_StartAddress, e.g.
;"Start ENC28J60_18F47Q43 build 395 04/11/2026 05:40, reset power-on, DHCP, MAC 00:1E:C0:00:00:04, link 0.0 s,
;web 80, MQTT 192.168.0.126"
;If Syslog_Begin = 0 Then Exit Sub
	rcall	FN_SYSLOG_BEGIN
	banksel	SYSLOG_BEGIN
	movf	SYSLOG_BEGIN,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF357
;If Syslog_Begin = 0 Then Exit Sub
	banksel	0
	return
;If Syslog_Begin = 0 Then Exit Sub
ENDIF357
;Syslog_Text "Start "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable157
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable157
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable157
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Text SOURCEFILE
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable330
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable330
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable330
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*23
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Text " build "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable158
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable158
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable158
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*7
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Text GCBBuildStr
	call	FN_GCBBUILDSTR
	movlw	low GCBBUILDSTR
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high GCBBUILDSTR
	movwf	SysSYSLOGTEXTHandler_H,BANKED
	banksel	0
	rcall	SYSLOG_TEXT
;GCBBuildTimeStr is "MM-DD-YYYY HH:MM:SS": shown as DD/MM/YYYY HH:MM
;Syslog_BuildTime = GCBBuildTimeStr
	call	FN_GCBBUILDTIMESTR
	lfsr	1,SYSLOG_BUILDTIME
	lfsr	0,GCBBUILDTIMESTR
	rcall	SYSCOPYSTRING
;Syslog_Text " "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Built 4, 2
	movlw	4
	banksel	SYSLOGBUILTFROM
	movwf	SYSLOGBUILTFROM,BANKED
	movlw	2
	movwf	SYSLOGBUILTCOUNT,BANKED
	banksel	0
	rcall	SYSLOG_BUILT
;Syslog_Text "/"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable159
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable159
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable159
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Built 1, 2
	movlw	1
	banksel	SYSLOGBUILTFROM
	movwf	SYSLOGBUILTFROM,BANKED
	movlw	2
	movwf	SYSLOGBUILTCOUNT,BANKED
	banksel	0
	rcall	SYSLOG_BUILT
;Syslog_Text "/"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable159
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable159
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable159
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Built 7, 10
	movlw	7
	banksel	SYSLOGBUILTFROM
	movwf	SYSLOGBUILTFROM,BANKED
	movlw	10
	movwf	SYSLOGBUILTCOUNT,BANKED
	banksel	0
	rcall	SYSLOG_BUILT
;Syslog_Text ", reset "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable160
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable160
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable160
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*8
	banksel	0
	rcall	SYSLOG_TEXT
;Select Case Syslog_ResetCause
;Case SYSLOG_RESET_POWER: Syslog_Text "power-on"
SysSelect5Case1
	movlw	6
	banksel	SYSLOG_RESETCAUSE
	subwf	SYSLOG_RESETCAUSE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect5Case2
;Case SYSLOG_RESET_POWER: Syslog_Text "power-on"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable161
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable161
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable161
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*8
	banksel	0
	rcall	SYSLOG_TEXT
;Case SYSLOG_RESET_BROWNOUT: Syslog_Text "brown-out"
	bra	SysSelectEnd5
SysSelect5Case2
	movlw	5
	subwf	SYSLOG_RESETCAUSE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect5Case3
;Case SYSLOG_RESET_BROWNOUT: Syslog_Text "brown-out"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable162
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable162
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable162
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*9
	banksel	0
	rcall	SYSLOG_TEXT
;Case SYSLOG_RESET_STACK: Syslog_Text "stack"
	bra	SysSelectEnd5
SysSelect5Case3
	movlw	4
	subwf	SYSLOG_RESETCAUSE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect5Case4
;Case SYSLOG_RESET_STACK: Syslog_Text "stack"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable163
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable163
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable163
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*5
	banksel	0
	rcall	SYSLOG_TEXT
;Case SYSLOG_RESET_WATCHDOG: Syslog_Text "watchdog"
	bra	SysSelectEnd5
SysSelect5Case4
	movlw	3
	subwf	SYSLOG_RESETCAUSE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect5Case5
;Case SYSLOG_RESET_WATCHDOG: Syslog_Text "watchdog"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable164
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable164
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable164
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*8
	banksel	0
	rcall	SYSLOG_TEXT
;Case SYSLOG_RESET_SOFTWARE: Syslog_Text "software"
	bra	SysSelectEnd5
SysSelect5Case5
	movlw	2
	subwf	SYSLOG_RESETCAUSE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect5Case6
;Case SYSLOG_RESET_SOFTWARE: Syslog_Text "software"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable165
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable165
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable165
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*8
	banksel	0
	rcall	SYSLOG_TEXT
;Case SYSLOG_RESET_MCLR: Syslog_Text "MCLR"
	bra	SysSelectEnd5
SysSelect5Case6
	decf	SYSLOG_RESETCAUSE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	SysSelect5Case7
;Case SYSLOG_RESET_MCLR: Syslog_Text "MCLR"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable166
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable166
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable166
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*4
	banksel	0
	rcall	SYSLOG_TEXT
;Case Else: Syslog_Text "other"
	bra	SysSelectEnd5
SysSelect5Case7
;Case Else: Syslog_Text "other"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable167
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable167
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable167
	movwf	TBLPTRU,ACCESS
	banksel	0
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*5
	banksel	0
	rcall	SYSLOG_TEXT
;End Select
SysSelectEnd5
;If DHCP_Bound = 1 Then
	decf	DHCP_BOUND,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ELSE358_1
;Syslog_Text ", DHCP"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable168
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable168
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable168
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	rcall	SYSLOG_TEXT
;Else
	bra	ENDIF358
ELSE358_1
;Syslog_Text ", fixed"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable169
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable169
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable169
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*7
	banksel	0
	rcall	SYSLOG_TEXT
;End If
ENDIF358
;Syslog_Text ", MAC "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable170
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable170
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable170
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Hex MY_MAC1 : Syslog_Text ":" : Syslog_Hex MY_MAC2 : Syslog_Text ":" : Syslog_Hex MY_MAC3 : Syslog_Text ":"
	banksel	SYSLOGHEXVALUE
	clrf	SYSLOGHEXVALUE,BANKED
	banksel	0
	rcall	SYSLOG_HEX
;Syslog_Hex MY_MAC1 : Syslog_Text ":" : Syslog_Hex MY_MAC2 : Syslog_Text ":" : Syslog_Hex MY_MAC3 : Syslog_Text ":"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Hex MY_MAC1 : Syslog_Text ":" : Syslog_Hex MY_MAC2 : Syslog_Text ":" : Syslog_Hex MY_MAC3 : Syslog_Text ":"
	movlw	30
	banksel	SYSLOGHEXVALUE
	movwf	SYSLOGHEXVALUE,BANKED
	banksel	0
	rcall	SYSLOG_HEX
;Syslog_Hex MY_MAC1 : Syslog_Text ":" : Syslog_Hex MY_MAC2 : Syslog_Text ":" : Syslog_Hex MY_MAC3 : Syslog_Text ":"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Hex MY_MAC1 : Syslog_Text ":" : Syslog_Hex MY_MAC2 : Syslog_Text ":" : Syslog_Hex MY_MAC3 : Syslog_Text ":"
	movlw	192
	banksel	SYSLOGHEXVALUE
	movwf	SYSLOGHEXVALUE,BANKED
	banksel	0
	rcall	SYSLOG_HEX
;Syslog_Hex MY_MAC1 : Syslog_Text ":" : Syslog_Hex MY_MAC2 : Syslog_Text ":" : Syslog_Hex MY_MAC3 : Syslog_Text ":"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Hex MY_MAC4 : Syslog_Text ":" : Syslog_Hex MY_MAC5 : Syslog_Text ":" : Syslog_Hex MY_MAC6
	banksel	SYSLOGHEXVALUE
	clrf	SYSLOGHEXVALUE,BANKED
	banksel	0
	rcall	SYSLOG_HEX
;Syslog_Hex MY_MAC4 : Syslog_Text ":" : Syslog_Hex MY_MAC5 : Syslog_Text ":" : Syslog_Hex MY_MAC6
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Hex MY_MAC4 : Syslog_Text ":" : Syslog_Hex MY_MAC5 : Syslog_Text ":" : Syslog_Hex MY_MAC6
	banksel	SYSLOGHEXVALUE
	clrf	SYSLOGHEXVALUE,BANKED
	banksel	0
	rcall	SYSLOG_HEX
;Syslog_Hex MY_MAC4 : Syslog_Text ":" : Syslog_Hex MY_MAC5 : Syslog_Text ":" : Syslog_Hex MY_MAC6
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Hex MY_MAC4 : Syslog_Text ":" : Syslog_Hex MY_MAC5 : Syslog_Text ":" : Syslog_Hex MY_MAC6
	movlw	8
	banksel	SYSLOGHEXVALUE
	movwf	SYSLOGHEXVALUE,BANKED
	banksel	0
	rcall	SYSLOG_HEX
;Time Stack_StartAddress waited for the link, in tenths of a second (300 = no link after 30 s)
;If Stack_LinkTenths >= 300 Then
	movff	STACK_LINKTENTHS,SysWORDTempA
	movff	STACK_LINKTENTHS_H,SysWORDTempA_H
	movlw	44
	movwf	SysWORDTempB,ACCESS
	movlw	1
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ELSE359_1
;Syslog_Text ", no link"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable171
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable171
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable171
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*9
	banksel	0
	rcall	SYSLOG_TEXT
;Else
	bra	ENDIF359
ELSE359_1
;Syslog_Text ", link "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable172
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable172
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable172
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*7
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number Stack_LinkTenths / 10
	movff	STACK_LINKTENTHS,SysWORDTempA
	movff	STACK_LINKTENTHS_H,SysWORDTempA_H
	movlw	10
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSDIVSUB16
	movff	SysWORDTempA,SYSLOGVALUE
	movff	SysWORDTempA_H,SYSLOGVALUE_H
	rcall	SYSLOG_NUMBER
;Syslog_Text "."
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number Stack_LinkTenths % 10
	movff	STACK_LINKTENTHS,SysWORDTempA
	movff	STACK_LINKTENTHS_H,SysWORDTempA_H
	movlw	10
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSDIVSUB16
	movff	SysWORDTempX,SYSLOGVALUE
	movff	SysWORDTempX_H,SYSLOGVALUE_H
	rcall	SYSLOG_NUMBER
;Syslog_Text " s"
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable173
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable173
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable173
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*2
	banksel	0
	rcall	SYSLOG_TEXT
;End If
ENDIF359
;Syslog_Text ", web "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable174
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable174
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable174
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*6
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number TCP_LISTEN_PORT
	movlw	80
	banksel	SYSLOGVALUE
	movwf	SYSLOGVALUE,BANKED
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	rcall	SYSLOG_NUMBER
;Syslog_Text ", MQTT "
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable175
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable175
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable175
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*7
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number MQTT_BROKER1 : Syslog_Text "." : Syslog_Number MQTT_BROKER2 : Syslog_Text "."
	movlw	192
	banksel	SYSLOGVALUE
	movwf	SYSLOGVALUE,BANKED
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	rcall	SYSLOG_NUMBER
;Syslog_Number MQTT_BROKER1 : Syslog_Text "." : Syslog_Number MQTT_BROKER2 : Syslog_Text "."
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number MQTT_BROKER1 : Syslog_Text "." : Syslog_Number MQTT_BROKER2 : Syslog_Text "."
	movlw	168
	banksel	SYSLOGVALUE
	movwf	SYSLOGVALUE,BANKED
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	rcall	SYSLOG_NUMBER
;Syslog_Number MQTT_BROKER1 : Syslog_Text "." : Syslog_Number MQTT_BROKER2 : Syslog_Text "."
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number MQTT_BROKER3 : Syslog_Text "." : Syslog_Number MQTT_BROKER4
	banksel	SYSLOGVALUE
	clrf	SYSLOGVALUE,BANKED
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	rcall	SYSLOG_NUMBER
;Syslog_Number MQTT_BROKER3 : Syslog_Text "." : Syslog_Number MQTT_BROKER4
	lfsr	1,SYSSTRINGPARAM2
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	rcall	SYSREADSTRING
	movlw	low SYSSTRINGPARAM2
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM2
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM2*1
	banksel	0
	rcall	SYSLOG_TEXT
;Syslog_Number MQTT_BROKER3 : Syslog_Text "." : Syslog_Number MQTT_BROKER4
	movlw	126
	banksel	SYSLOGVALUE
	movwf	SYSLOGVALUE,BANKED
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	rcall	SYSLOG_NUMBER
;Syslog_End
	bra	SYSLOG_END

;********************************************************************************

;Source: ENC28J60_Syslog.h (147)
SYSLOG_TEXT
;Add the text; characters past the end of the frame buffer are dropped
;Dim SyslogIndex As Byte
;For SyslogIndex = 1 To Len(SyslogText)
	movff	SysSYSLOGTEXTHandler,SysLENTEMPHandler
	movff	SysSYSLOGTEXTHandler_H,SysLENTEMPHandler_H
	call	FN_LEN
;Legacy method
	banksel	SYSLOGINDEX
	clrf	SYSLOGINDEX,BANKED
	movlw	1
	banksel	LEN
	subwf	LEN,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd30
SysForLoop30
	banksel	SYSLOGINDEX
	incf	SYSLOGINDEX,F,BANKED
;If Syslog_Pos < ETH_BUFFER_SIZE Then
	movff	SYSLOG_POS,SysWORDTempA
	movff	SYSLOG_POS_H,SysWORDTempA_H
	movlw	88
	movwf	SysWORDTempB,ACCESS
	movlw	2
	movwf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF353
;EthFrame(Syslog_Pos) = SyslogText(SyslogIndex)
	banksel	SYSLOGINDEX
	movf	SYSLOGINDEX,W,BANKED
	addwf	SysSYSLOGTEXTHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysSYSLOGTEXTHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	POSTINC0,SysArrayTemp1
	movff	SysArrayTemp1,SysArrayTemp2
	lfsr	0,ETHFRAME
	movf	SYSLOG_POS,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	SYSLOG_POS_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp2,POSTINC0
;Syslog_Pos++
	incf	SYSLOG_POS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SYSLOG_POS_H,F,BANKED
;End If
ENDIF353
;Next
	banksel	LEN
	movf	LEN,W,BANKED
	banksel	SYSLOGINDEX
	subwf	SYSLOGINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop30
SysForLoopEnd30
	banksel	0
	return

;********************************************************************************

;Source: system.h (3271)
SYSMULTSUB16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysWordTempX as word
;X = LowA * LowB
;movf SysWordTempA, W
	movf	SYSWORDTEMPA, W,ACCESS
;mulwf SysWordTempB
	mulwf	SYSWORDTEMPB,ACCESS
;movff PRODL, SysWordTempX
	movff	PRODL, SYSWORDTEMPX
;movff PRODH, SysWordTempX_H
	movff	PRODH, SYSWORDTEMPX_H
;HighX += LowA * HighB
;movf SysWordTempA, W
	movf	SYSWORDTEMPA, W,ACCESS
;mulwf SysWordTempB_H
	mulwf	SYSWORDTEMPB_H,ACCESS
;movf PRODL, W
	movf	PRODL, W,ACCESS
;addwf SysWordTempX_H, F
	addwf	SYSWORDTEMPX_H, F,ACCESS
;HighX += HighA * LowB
;movf SysWordTempA_H, W
	movf	SYSWORDTEMPA_H, W,ACCESS
;mulwf SysWordTempB
	mulwf	SYSWORDTEMPB,ACCESS
;movf PRODL, W
	movf	PRODL, W,ACCESS
;addwf SysWordTempX_H, F
	addwf	SYSWORDTEMPX_H, F,ACCESS
;PRODL = HighA * HighB
;movf SysWordTempA_H, F
	movf	SYSWORDTEMPA_H, F,ACCESS
;mulwf SysWordTempB_H
	mulwf	SYSWORDTEMPB_H,ACCESS
	return

;********************************************************************************

;Source: system.h (3388)
SYSMULTSUB32
;dim SysLongTempA as long
;dim SysLongTempB as long
;dim SysLongTempX as long
;Can't use normal SysDivMult variables for 32 bit, they overlap with
;SysLongTemp variables
;dim SysLongDivMultA as long
;dim SysLongDivMultB as long
;dim SysLongDivMultX as long
;SysLongDivMultA = SysLongTempA
	movff	SYSLONGTEMPA,SYSLONGDIVMULTA
	movff	SYSLONGTEMPA_H,SYSLONGDIVMULTA_H
	movff	SYSLONGTEMPA_U,SYSLONGDIVMULTA_U
	movff	SYSLONGTEMPA_E,SYSLONGDIVMULTA_E
;SysLongDivMultB = SysLongTempB
	movff	SYSLONGTEMPB,SYSLONGDIVMULTB
	movff	SYSLONGTEMPB_H,SYSLONGDIVMULTB_H
	movff	SYSLONGTEMPB_U,SYSLONGDIVMULTB_U
	movff	SYSLONGTEMPB_E,SYSLONGDIVMULTB_E
;SysLongDivMultX = 0
	banksel	SYSLONGDIVMULTX
	clrf	SYSLONGDIVMULTX,BANKED
	clrf	SYSLONGDIVMULTX_H,BANKED
	clrf	SYSLONGDIVMULTX_U,BANKED
	clrf	SYSLONGDIVMULTX_E,BANKED
MUL32LOOP
;IF SysLongDivMultB.0 ON then SysLongDivMultX += SysLongDivMultA
	banksel	SYSLONGDIVMULTB
	btfss	SYSLONGDIVMULTB,0,BANKED
	bra	ENDIF367
;IF SysLongDivMultB.0 ON then SysLongDivMultX += SysLongDivMultA
	movf	SYSLONGDIVMULTA,W,BANKED
	addwf	SYSLONGDIVMULTX,F,BANKED
	movf	SYSLONGDIVMULTA_H,W,BANKED
	addwfc	SYSLONGDIVMULTX_H,F,BANKED
	movf	SYSLONGDIVMULTA_U,W,BANKED
	addwfc	SYSLONGDIVMULTX_U,F,BANKED
	movf	SYSLONGDIVMULTA_E,W,BANKED
	addwfc	SYSLONGDIVMULTX_E,F,BANKED
;IF SysLongDivMultB.0 ON then SysLongDivMultX += SysLongDivMultA
ENDIF367
;set STATUS.C OFF
	bcf	STATUS,C,ACCESS
;rotate SysLongDivMultB right
	rrcf	SYSLONGDIVMULTB_E,F,BANKED
	rrcf	SYSLONGDIVMULTB_U,F,BANKED
	rrcf	SYSLONGDIVMULTB_H,F,BANKED
	rrcf	SYSLONGDIVMULTB,F,BANKED
;set STATUS.C off
	bcf	STATUS,C,ACCESS
;rotate SysLongDivMultA left
	rlcf	SYSLONGDIVMULTA,F,BANKED
	rlcf	SYSLONGDIVMULTA_H,F,BANKED
	rlcf	SYSLONGDIVMULTA_U,F,BANKED
	rlcf	SYSLONGDIVMULTA_E,F,BANKED
;if SysLongDivMultB > 0 then goto MUL32LOOP
	movff	SYSLONGDIVMULTB,SysLONGTempB
	movff	SYSLONGDIVMULTB_H,SysLONGTempB_H
	movff	SYSLONGDIVMULTB_U,SysLONGTempB_U
	movff	SYSLONGDIVMULTB_E,SysLONGTempB_E
	clrf	SysLONGTempA,ACCESS
	clrf	SysLONGTempA_H,ACCESS
	clrf	SysLONGTempA_U,ACCESS
	clrf	SysLONGTempA_E,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN32
	btfsc	SysByteTempX,0,ACCESS
;if SysLongDivMultB > 0 then goto MUL32LOOP
	bra	MUL32LOOP
;if SysLongDivMultB > 0 then goto MUL32LOOP
;SysLongTempX = SysLongDivMultX
	movff	SYSLONGDIVMULTX,SYSLONGTEMPX
	movff	SYSLONGDIVMULTX_H,SYSLONGTEMPX_H
	movff	SYSLONGDIVMULTX_U,SYSLONGTEMPX_U
	movff	SYSLONGDIVMULTX_E,SYSLONGTEMPX_E
	return

;********************************************************************************

;Source: system.h (2157)
SYSREADSTRING
;Dim SysCalcTempA As Byte
;Dim SysStringLength As Byte
;ChipFamily 16 support
;Get length
;TBLRD*+
	tblrd*+
;movff TABLAT,SysCalcTempA
	movff	TABLAT,SYSCALCTEMPA
;movff TABLAT,INDF1
	movff	TABLAT,INDF1
;goto SysStringReadCheck
	bra	SYSSTRINGREADCHECK
SYSREADSTRINGPART
;TBLRD*+
	tblrd*+
;movf TABLAT, W
	movf	TABLAT, W,ACCESS
;movwf SysCalcTempA
	movwf	SYSCALCTEMPA,ACCESS
;addwf SysStringLength,F
	addwf	SYSSTRINGLENGTH,F,ACCESS
;Check length
SYSSTRINGREADCHECK
;If length is 0, exit
;movf SysCalcTempA,F
	movf	SYSCALCTEMPA,F,ACCESS
;btfsc STATUS,Z
	btfsc	STATUS,Z,ACCESS
;return
	return
;Copy
SYSSTRINGREAD
;Copy char
;TBLRD*+
	tblrd*+
;movff TABLAT,PREINC1
	movff	TABLAT,PREINC1
;decfsz SysCalcTempA, F
	decfsz	SYSCALCTEMPA, F,ACCESS
;goto SysStringRead
	bra	SYSSTRINGREAD
	return

;********************************************************************************

SysStringTables

StringTable4
	db	13,116,105,109,101,46,110,105,115,116,46,103,111,118


StringTable5
	db	14,119,119,119,46,103,105,116,104,117,98,46,99,111,109


StringTable6
	db	20,110,111,45,115,117,99,104,45,104,111,115,116,46,105,110,118,97,108,105,100


StringTable12
	db	8,101,110,99,50,56,106,54,48


StringTable13
	db	8,65,110,111,98,105,117,109,33


StringTable14
	db	37,104,111,109,101,97,115,115,105,115,116,97,110,116,47,100,101,118,105,99,101,47
	db	119,105,122,53,50,48,48,45,56,47,99,111,110,102,105,103


StringTable15
	db	15,84,101,115,116,32,48,50,50,32,87,73,90,78,69,84


StringTable16
	db	4,77,65,67,32


StringTable17
	db	6,68,72,67,80,58,32


StringTable18
	db	5,102,114,111,109,32


StringTable19
	db	16,102,97,105,108,101,100,44,32,102,105,120,101,100,32,73,80


StringTable20
	db	7,76,105,110,107,32,117,112


StringTable21
	db	9,76,105,110,107,32,100,111,119,110


StringTable22
	db	12,68,72,67,80,32,114,101,110,101,119,101,100


StringTable23
	db	17,68,72,67,80,32,114,101,110,101,119,32,102,97,105,108,101,100


StringTable24
	db	1,63


StringTable25
	db	1,100


StringTable26
	db	1,112


StringTable27
	db	1,104


StringTable28
	db	1,105


StringTable29
	db	1,101


StringTable30
	db	4,73,80,58,32


StringTable31
	db	17,110,111,116,32,97,110,32,73,80,32,97,100,100,114,101,115,115


StringTable32
	db	1,108


StringTable33
	db	12,67,111,110,115,111,108,101,32,109,115,103,32


StringTable34
	db	11,83,121,115,108,111,103,32,115,101,110,116


StringTable35
	db	9,78,111,32,115,121,115,108,111,103


StringTable36
	db	1,116


StringTable37
	db	1,121


StringTable38
	db	1,119


StringTable39
	db	21,68,72,67,80,32,102,97,105,108,101,100,44,32,102,105,120,101,100,32,73,80


StringTable40
	db	1,110


StringTable44
	db	11,32,32,114,101,106,101,99,116,101,100,32


StringTable46
	db	10,63,32,102,111,114,32,104,101,108,112


StringTable47
	db	9,75,101,121,115,58,32,100,32,104


StringTable48
	db	2,32,112


StringTable49
	db	4,32,105,32,101


StringTable50
	db	2,32,108


StringTable51
	db	4,32,116,32,121


StringTable52
	db	2,32,119


StringTable53
	db	2,32,110


StringTable55
	db	2,32,63


StringTable56
	db	1,32


StringTable57
	db	7,102,97,105,108,101,100,32


StringTable58
	db	5,83,78,84,80,32


StringTable59
	db	9,84,105,109,101,32,115,101,116,32


StringTable60
	db	1,48


StringTable61
	db	1,58


StringTable62
	db	17,97,110,115,119,101,114,32,114,101,106,101,99,116,101,100,32,40


StringTable63
	db	1,41


StringTable64
	db	22,84,105,109,101,32,97,110,115,119,101,114,32,114,101,106,101,99,116,101,100,44
	db	32


StringTable65
	db	7,32,115,111,32,102,97,114


StringTable66
	db	9,110,111,32,97,110,115,119,101,114


StringTable67
	db	3,73,80,32


StringTable68
	db	7,32,32,109,97,115,107,32


StringTable69
	db	10,32,32,103,97,116,101,119,97,121,32


StringTable70
	db	8,32,32,108,101,97,115,101,32


StringTable71
	db	7,32,115,32,108,101,102,116


StringTable72
	db	7,32,32,102,105,120,101,100


StringTable73
	db	6,32,32,68,78,83,32


StringTable74
	db	1,46


StringTable75
	db	1,57


StringTable76
	db	9,119,105,122,53,50,48,48,45,56


StringTable77
	db	16,119,105,122,53,50,48,48,45,56,47,115,116,97,116,117,115


StringTable78
	db	16,119,105,122,53,50,48,48,45,56,47,118,97,108,117,101,115


StringTable79
	db	15,119,105,122,53,50,48,48,45,56,47,108,101,100,47,43


StringTable80
	db	14,119,105,122,53,50,48,48,45,56,47,108,101,100,47


StringTable81
	db	13,32,80,73,67,49,56,70,52,55,81,52,51,32


StringTable82
	db	6,32,77,72,122,44,32


StringTable84
	db	1,87


StringTable85
	db	3,52,53,50


StringTable86
	db	19,49,49,45,50,49,45,50,48,50,54,32,48,57,58,53,54,58,53,55


StringTable87
	db	40,87,73,90,110,101,116,32,99,104,105,112,32,114,101,115,101,116,32,102,111,117
	db	110,100,32,45,32,115,101,116,32,117,112,32,97,103,97,105,110,32,40


StringTable88
	db	42,87,73,90,110,101,116,32,99,104,105,112,32,114,101,115,101,116,32,102,111,117
	db	110,100,32,97,110,100,32,115,101,116,32,117,112,32,97,103,97,105,110,44,32


StringTable89
	db	18,83,80,73,32,101,114,114,111,114,32,102,108,97,103,115,32,48,120


StringTable90
	db	5,32,82,88,82,69


StringTable91
	db	5,32,84,88,87,69


StringTable92
	db	6,32,82,88,79,73,70


StringTable93
	db	6,32,84,88,85,73,70


StringTable94
	db	2,44,32


StringTable95
	db	53,76,101,97,115,101,32,109,97,115,107,32,47,32,103,97,116,101,119,97,121,32
	db	110,111,116,32,117,115,97,98,108,101,32,45,32,116,104,101,32,102,105,120,101,100
	db	32,111,110,101,115,32,117,115,101,100


StringTable96
	db	5,80,105,110,103,32


StringTable97
	db	6,32,119,105,116,104,32


StringTable98
	db	15,32,98,121,116,101,115,32,111,102,32,100,97,116,97,58


StringTable99
	db	11,82,101,112,108,121,32,102,114,111,109,32


StringTable100
	db	6,58,32,115,101,113,61


StringTable101
	db	6,32,116,105,109,101,61


StringTable102
	db	3,32,109,115


StringTable103
	db	43,68,101,115,116,105,110,97,116,105,111,110,32,104,111,115,116,32,117,110,114,101
	db	97,99,104,97,98,108,101,32,40,110,111,32,65,82,80,32,114,101,112,108,121,41


StringTable104
	db	23,82,101,113,117,101,115,116,32,116,105,109,101,100,32,111,117,116,32,40,115,101
	db	113,61


StringTable105
	db	21,87,73,90,110,101,116,58,32,110,111,32,99,104,105,112,32,102,111,117,110,100


StringTable106
	db	18,32,32,87,53,50,48,48,32,118,101,114,115,105,111,110,32,48,120


StringTable107
	db	11,32,40,119,97,110,116,115,32,48,51,41


StringTable110
	db	11,32,118,101,114,115,105,111,110,32,48,120


StringTable112
	db	6,32,32,77,65,67,32


StringTable113
	db	5,76,105,110,107,32


StringTable114
	db	2,117,112


StringTable115
	db	4,100,111,119,110


StringTable116
	db	4,32,40,48,120


StringTable117
	db	10,41,32,32,115,111,99,107,101,116,115


StringTable118
	db	12,83,80,73,32,102,108,97,103,115,32,48,120


StringTable119
	db	9,32,32,101,114,114,111,114,115,32


StringTable127
	db	11,72,84,84,80,32,112,97,103,101,115,32


StringTable128
	db	12,32,32,110,111,116,32,102,111,117,110,100,32


StringTable129
	db	10,32,32,97,99,116,105,111,110,115,32


StringTable134
	db	9,77,81,84,84,32,108,111,115,116


StringTable135
	db	7,111,102,102,108,105,110,101


StringTable136
	db	13,77,81,84,84,32,114,101,102,117,115,101,100,32


StringTable137
	db	10,77,81,84,84,32,114,101,97,100,121


StringTable138
	db	10,68,72,67,80,32,115,101,110,116,32


StringTable139
	db	9,32,32,111,102,102,101,114,115,32


StringTable140
	db	7,32,32,97,99,107,115,32


StringTable141
	db	7,32,32,110,97,107,115,32


StringTable142
	db	11,32,32,114,101,110,101,119,97,108,115,32


StringTable143
	db	6,32,32,98,97,100,32


StringTable144
	db	11,32,32,116,105,109,101,111,117,116,115,32


StringTable145
	db	12,84,105,109,101,32,110,111,116,32,115,101,116


StringTable146
	db	1,45


StringTable147
	db	4,32,85,84,67


StringTable148
	db	14,83,78,84,80,32,114,101,113,117,101,115,116,115,32


StringTable149
	db	10,32,32,114,101,112,108,105,101,115,32


StringTable150
	db	11,32,32,110,111,32,114,111,117,116,101,32


StringTable151
	db	10,32,32,115,116,114,97,116,117,109,32


StringTable152
	db	12,68,78,83,32,113,117,101,114,105,101,115,32


StringTable153
	db	10,32,32,97,110,115,119,101,114,115,32


StringTable154
	db	1,60


StringTable155
	db	1,62


StringTable156
	db	2,58,32


StringTable157
	db	6,83,116,97,114,116,32


StringTable158
	db	7,32,98,117,105,108,100,32


StringTable159
	db	1,47


StringTable160
	db	8,44,32,114,101,115,101,116,32


StringTable161
	db	8,112,111,119,101,114,45,111,110


StringTable162
	db	9,98,114,111,119,110,45,111,117,116


StringTable163
	db	5,115,116,97,99,107


StringTable164
	db	8,119,97,116,99,104,100,111,103


StringTable165
	db	8,115,111,102,116,119,97,114,101


StringTable166
	db	4,77,67,76,82


StringTable167
	db	5,111,116,104,101,114


StringTable168
	db	6,44,32,68,72,67,80


StringTable169
	db	7,44,32,102,105,120,101,100


StringTable170
	db	6,44,32,77,65,67,32


StringTable171
	db	9,44,32,110,111,32,108,105,110,107


StringTable172
	db	7,44,32,108,105,110,107,32


StringTable173
	db	2,32,115


StringTable174
	db	6,44,32,119,101,98,32


StringTable175
	db	7,44,32,77,81,84,84,32


StringTable176
	db	12,83,121,115,108,111,103,32,115,101,110,116,32


StringTable177
	db	12,32,32,110,111,32,115,101,114,118,101,114,32


StringTable239
	db	1,44


StringTable330
	db	23,87,73,90,78,69,84,95,49,56,70,52,55,81,52,51,95,87,53,50,48,48,45,56


StringTable331
	db	8,49,56,70,52,55,81,52,51


;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (563)
TAKEVALUES
;The dashboard values now: AN2, AN3, page requests, PORTB, PORTD. First reading after a channel switch discarded
;PageValue(1) = ReadAD(AN2)
	movlw	2
	movwf	ADREADPORT,ACCESS
	call	FN_READAD206
	movffl	SYSREADADBYTE,SYSPAGEVALUE_1
;PageValue(1) = ReadAD(AN2)
	movlw	2
	movwf	ADREADPORT,ACCESS
	call	FN_READAD206
	movffl	SYSREADADBYTE,SYSPAGEVALUE_1
;PageValue(2) = ReadAD(AN3)
	movlw	3
	movwf	ADREADPORT,ACCESS
	call	FN_READAD206
	movffl	SYSREADADBYTE,SYSPAGEVALUE_2
;PageValue(2) = ReadAD(AN3)
	movlw	3
	movwf	ADREADPORT,ACCESS
	call	FN_READAD206
	movffl	SYSREADADBYTE,SYSPAGEVALUE_2
;PageValue(3) = RequestCount
	movffl	REQUESTCOUNT,SYSPAGEVALUE_3
;PageValue(4) = PORTB
	movffl	PORTB,SYSPAGEVALUE_4
;PageValue(5) = PORTD
	movffl	PORTD,SYSPAGEVALUE_5
;The time: 6 = 0 no SNTP in the build, 1 no time yet, 2 valid; 7-12 year - 2000, month, day, hour, minute, second
;PageValue(6) = 0
	banksel	SYSPAGEVALUE_6
	clrf	SYSPAGEVALUE_6,BANKED
;PageValue(6) = 1
	movlw	1
	movwf	SYSPAGEVALUE_6,BANKED
;If SNTP_Valid = 1 Then
	banksel	SNTP_VALID
	decf	SNTP_VALID,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF401
;SNTP_Now
	banksel	0
	call	SNTP_NOW
;PageValue(6) = 2
	movlw	2
	banksel	SYSPAGEVALUE_6
	movwf	SYSPAGEVALUE_6,BANKED
;PageValue(7) = SNTP_Year - 2000
	movlw	208
	banksel	SNTP_YEAR
	subwf	SNTP_YEAR,W,BANKED
	banksel	SYSPAGEVALUE_7
	movwf	SYSPAGEVALUE_7,BANKED
;PageValue(8) = SNTP_Month
	movffl	SNTP_MONTH,SYSPAGEVALUE_8
;PageValue(9) = SNTP_Day
	movffl	SNTP_DAY,SYSPAGEVALUE_9
;PageValue(10) = SNTP_Hour
	movffl	SNTP_HOUR,SYSPAGEVALUE_10
;PageValue(11) = SNTP_Minute
	movffl	SNTP_MINUTE,SYSPAGEVALUE_11
;PageValue(12) = SNTP_Second
	movffl	SNTP_SECOND,SYSPAGEVALUE_12
;End If
ENDIF401
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (818)
FN_TCP_CLIENTBUSY
;1 while the chip has not yet taken the whole stream (the next TCP_ClientSend must wait)
;TCP_ClientBusy = WIZ_Streaming(WIZ_SOCK_CLIENT)
	movffl	SYSWIZ_STREAMING_1,TCP_CLIENTBUSY
	return

;********************************************************************************

;Source: WIZ_Stack.h (847)
TCP_CLIENTCLOSE
;End the client (the application gave up on it): FIN, then closed at once so TCP_ClientState reads TCP_LISTEN
;Dim WizCcWait As Byte
;If WIZ_Status(WIZ_SOCK_CLIENT) = WIZ_SOCK_ESTABLISHED Then
	movlw	1
	banksel	WIZSTSOCK
	movwf	WIZSTSOCK,BANKED
	banksel	0
	call	FN_WIZ_STATUS
	movlw	23
	banksel	WIZ_STATUS
	subwf	WIZ_STATUS,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF435
;WIZ_Command WIZ_SOCK_CLIENT, WIZ_CMD_DISCON
	movlw	1
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	8
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;For WizCcWait = 1 To 50
;Legacy method
	banksel	WIZCCWAIT
	clrf	WIZCCWAIT,BANKED
SysForLoop35
	incf	WIZCCWAIT,F,BANKED
;If WIZ_Status(WIZ_SOCK_CLIENT) = WIZ_SOCK_CLOSED Then Exit For
	movlw	1
	banksel	WIZSTSOCK
	movwf	WIZSTSOCK,BANKED
	banksel	0
	call	FN_WIZ_STATUS
	banksel	WIZ_STATUS
	movf	WIZ_STATUS,F,BANKED
	btfsc	STATUS, Z,ACCESS
;If WIZ_Status(WIZ_SOCK_CLIENT) = WIZ_SOCK_CLOSED Then Exit For
	bra	SysForLoopEnd35
;If WIZ_Status(WIZ_SOCK_CLIENT) = WIZ_SOCK_CLOSED Then Exit For
;Wait 2 ms
	movlw	2
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	banksel	0
	call	Delay_MS
;Next
	movlw	50
	banksel	WIZCCWAIT
	subwf	WIZCCWAIT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop35
SysForLoopEnd35
;End If
ENDIF435
;WIZ_Command WIZ_SOCK_CLIENT, WIZ_CMD_CLOSE
	movlw	1
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	16
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_ResetSocket WIZ_SOCK_CLIENT
	movlw	1
	banksel	WIZRSSOCK
	movwf	WIZRSSOCK,BANKED
	banksel	0
	goto	WIZ_RESETSOCKET

;********************************************************************************

;Source: WIZ_Stack.h (823)
TCP_CLIENTSEND
;Send TcpClientLength bytes on the client (built by TCP_FillData with TCP_Conn = 1), without close
;WIZ_CurSock = WIZ_SOCK_CLIENT
	movlw	1
	banksel	WIZ_CURSOCK
	movwf	WIZ_CURSOCK,BANKED
;TCP_SendStream TcpClientLength, 0
	movff	TCPCLIENTLENGTH,TCPSTREAMLENGTH
	movff	TCPCLIENTLENGTH_H,TCPSTREAMLENGTH_H
	banksel	TCPSTREAMCLOSE
	clrf	TCPSTREAMCLOSE,BANKED
	banksel	0
	rcall	TCP_SENDSTREAM
;WIZ_Pump WIZ_SOCK_CLIENT
	movlw	1
	banksel	WIZPMSOCK
	movwf	WIZPMSOCK,BANKED
	banksel	0
	goto	WIZ_PUMP

;********************************************************************************

;Source: WIZ_Stack.h (813)
FN_TCP_CLIENTSTATE
;The client's state: TCP_LISTEN (closed), TCP_SYN_SENT, TCP_ESTABLISHED, ...
;TCP_ClientState = WIZ_TcpState(WIZ_SOCK_CLIENT)
	movlw	1
	banksel	WIZTSSOCK
	movwf	WIZTSSOCK,BANKED
	banksel	0
	call	FN_WIZ_TCPSTATE
	movff	WIZ_TCPSTATE,TCP_CLIENTSTATE
	return

;********************************************************************************

;Source: WIZ_Stack.h (830)
TCP_CONNECT
;Open the client to TcpCon1-4, port TcpConPort, from a new local port. The chip finds the MAC (ARP) itself.
;TCP_ClientState tells when it is open
;If ENC_LinkUp = 0 Then Exit Sub
	banksel	ENC_LINKUP
	movf	ENC_LINKUP,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF432
;If ENC_LinkUp = 0 Then Exit Sub
	banksel	0
	return
;If ENC_LinkUp = 0 Then Exit Sub
ENDIF432
;If WIZ_TcpState(WIZ_SOCK_CLIENT) <> TCP_LISTEN Then Exit Sub
	movlw	1
	banksel	WIZTSSOCK
	movwf	WIZTSSOCK,BANKED
	banksel	0
	call	FN_WIZ_TCPSTATE
	banksel	WIZ_TCPSTATE
	movf	WIZ_TCPSTATE,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF433
;If WIZ_TcpState(WIZ_SOCK_CLIENT) <> TCP_LISTEN Then Exit Sub
	banksel	0
	return
;If WIZ_TcpState(WIZ_SOCK_CLIENT) <> TCP_LISTEN Then Exit Sub
ENDIF433
;TCP_NextClientPort++
	banksel	TCP_NEXTCLIENTPORT
	incf	TCP_NEXTCLIENTPORT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	TCP_NEXTCLIENTPORT_H,F,BANKED
;If TCP_NextClientPort < TCP_CLIENT_PORT_FIRST Then TCP_NextClientPort = TCP_CLIENT_PORT_FIRST
	movff	TCP_NEXTCLIENTPORT,SysWORDTempA
	movff	TCP_NEXTCLIENTPORT_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	movlw	192
	movwf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF434
;If TCP_NextClientPort < TCP_CLIENT_PORT_FIRST Then TCP_NextClientPort = TCP_CLIENT_PORT_FIRST
	banksel	TCP_NEXTCLIENTPORT
	clrf	TCP_NEXTCLIENTPORT,BANKED
	movlw	192
	movwf	TCP_NEXTCLIENTPORT_H,BANKED
;If TCP_NextClientPort < TCP_CLIENT_PORT_FIRST Then TCP_NextClientPort = TCP_CLIENT_PORT_FIRST
ENDIF434
;WIZ_ResetSocket WIZ_SOCK_CLIENT
	movlw	1
	banksel	WIZRSSOCK
	movwf	WIZRSSOCK,BANKED
	banksel	0
	call	WIZ_RESETSOCKET
;WIZ_Open WIZ_SOCK_CLIENT, WIZ_MODE_TCP, TCP_NextClientPort
	movlw	1
	banksel	WIZOPSOCK
	movwf	WIZOPSOCK,BANKED
	movlw	1
	movwf	WIZOPMODE,BANKED
	movff	TCP_NEXTCLIENTPORT,WIZOPPORT
	movff	TCP_NEXTCLIENTPORT_H,WIZOPPORT_H
	banksel	0
	call	WIZ_OPEN
;WIZ_Write WIZ_SOCK_CLIENT, WIZ_BLK_REG, WIZ_SN_DIPR, TcpCon1
	movlw	1
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	12
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	TCPCON1,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCK_CLIENT, WIZ_BLK_REG, WIZ_SN_DIPR + 1, TcpCon2
	movlw	1
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	13
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	TCPCON2,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCK_CLIENT, WIZ_BLK_REG, WIZ_SN_DIPR + 2, TcpCon3
	movlw	1
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	14
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	TCPCON3,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCK_CLIENT, WIZ_BLK_REG, WIZ_SN_DIPR + 3, TcpCon4
	movlw	1
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	15
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	TCPCON4,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write16 WIZ_SOCK_CLIENT, WIZ_BLK_REG, WIZ_SN_DPORT, TcpConPort
	movlw	1
	banksel	WIZW16SOCK
	movwf	WIZW16SOCK,BANKED
	movlw	1
	movwf	WIZW16BLK,BANKED
	movlw	16
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movff	TCPCONPORT,WIZW16DATA
	movff	TCPCONPORT_H,WIZW16DATA_H
	banksel	0
	call	WIZ_WRITE16
;WIZ_Command WIZ_SOCK_CLIENT, WIZ_CMD_CONNECT
	movlw	1
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	4
	movwf	WIZCMD,BANKED
	banksel	0
	bra	WIZ_COMMAND

;********************************************************************************

;Source: WIZ_Stack.h (895)
TCP_FILLDATA
;If TCP_Conn = 1 Then
	banksel	TCP_CONN
	decf	TCP_CONN,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF103
;MQTT_FillData TcpFillOffset, TcpFillCount
	movff	TCPFILLOFFSET,MQTTOFFSET
	movff	TCPFILLOFFSET_H,MQTTOFFSET_H
	movff	TCPFILLCOUNT,MQTTCOUNT
	movff	TCPFILLCOUNT_H,MQTTCOUNT_H
	banksel	0
	call	MQTT_FILLDATA
;Exit Sub
	return
;End If
ENDIF103
;If TCP_Conn = 0 Then HTTP_FillData TcpFillOffset, TcpFillCount
	movf	TCP_CONN,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF104
;If TCP_Conn = 0 Then HTTP_FillData TcpFillOffset, TcpFillCount
	movff	TCPFILLOFFSET,HTTPOFFSET
	movff	TCPFILLOFFSET_H,HTTPOFFSET_H
	movff	TCPFILLCOUNT,HTTPCOUNT
	movff	TCPFILLCOUNT_H,HTTPCOUNT_H
	banksel	0
	call	HTTP_FILLDATA
;If TCP_Conn = 0 Then HTTP_FillData TcpFillOffset, TcpFillCount
ENDIF104
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (877)
TCP_HANDLEDATA
;If TCP_Conn = 1 Then
	banksel	TCP_CONN
	decf	TCP_CONN,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF101
;MQTT_HandleData
	banksel	0
	call	MQTT_HANDLEDATA
;Exit Sub
	return
;End If
ENDIF101
;If TCP_Conn = 0 Then HTTP_HandleData
	movf	TCP_CONN,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF102
;If TCP_Conn = 0 Then HTTP_HandleData
	banksel	0
	call	HTTP_HANDLEDATA
;If TCP_Conn = 0 Then HTTP_HandleData
ENDIF102
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (788)
TCP_SENDSTREAM
;A reply of TcpStreamLength bytes on the socket being served (built by TCP_FillData); close = 1 ends the connection
;after it. Called from TCP_HandleData; ENC_Service sends it
;If WIZ_Streaming(WIZ_CurSock) = 1 Then Exit Sub
	lfsr	0,WIZ_STREAMING
	banksel	WIZ_CURSOCK
	movf	WIZ_CURSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	decf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF431
;If WIZ_Streaming(WIZ_CurSock) = 1 Then Exit Sub
	banksel	0
	return
;If WIZ_Streaming(WIZ_CurSock) = 1 Then Exit Sub
ENDIF431
;WIZ_StreamLength(WIZ_CurSock) = TcpStreamLength
	movff	TCPSTREAMLENGTH,SysArrayTemp1
	movff	TCPSTREAMLENGTH_H,SysArrayTemp1_H
	lfsr	0,WIZ_STREAMLENGTH
	movf	WIZ_CURSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;WIZ_StreamOffset(WIZ_CurSock) = 0
	banksel	SYSARRAYTEMP1
	clrf	SysArrayTemp1,BANKED
	clrf	SysArrayTemp1_H,BANKED
	lfsr	0,WIZ_STREAMOFFSET
	banksel	WIZ_CURSOCK
	movf	WIZ_CURSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;WIZ_StreamClose(WIZ_CurSock) = TcpStreamClose
	lfsr	0,WIZ_STREAMCLOSE
	movf	WIZ_CURSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	TCPSTREAMCLOSE,INDF0
;WIZ_Streaming(WIZ_CurSock) = 1
	lfsr	0,WIZ_STREAMING
	movf	WIZ_CURSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movlw	1
	movwf	INDF0,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (1109)
UDP_HANDLEDATAGRAM
;A datagram for us (as ENC28J60_Stack.h): to the module that owns the port
;If UDP_RxDstPort = DHCP_CLIENT_PORT Then
	movff	UDP_RXDSTPORT,SysWORDTempA
	movff	UDP_RXDSTPORT_H,SysWORDTempA_H
	movlw	68
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF110
;If UDP_RxSrcPort = DHCP_SERVER_PORT Then DHCP_ProcessReply
	movff	UDP_RXSRCPORT,SysWORDTempA
	movff	UDP_RXSRCPORT_H,SysWORDTempA_H
	movlw	67
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfsc	SysByteTempX,0,ACCESS
;If UDP_RxSrcPort = DHCP_SERVER_PORT Then DHCP_ProcessReply
	call	DHCP_PROCESSREPLY
;If UDP_RxSrcPort = DHCP_SERVER_PORT Then DHCP_ProcessReply
;Exit Sub
	return
;End If
ENDIF110
;If UDP_RxDstPort = DNS_LOCAL_PORT Then
	movff	UDP_RXDSTPORT,SysWORDTempA
	movff	UDP_RXDSTPORT_H,SysWORDTempA_H
	movlw	133
	movwf	SysWORDTempB,ACCESS
	movlw	195
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF111
;If UDP_RxSrcPort = DNS_SERVER_PORT Then DNS_ProcessReply
	movff	UDP_RXSRCPORT,SysWORDTempA
	movff	UDP_RXSRCPORT_H,SysWORDTempA_H
	movlw	53
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfsc	SysByteTempX,0,ACCESS
;If UDP_RxSrcPort = DNS_SERVER_PORT Then DNS_ProcessReply
	call	DNS_PROCESSREPLY
;If UDP_RxSrcPort = DNS_SERVER_PORT Then DNS_ProcessReply
;Exit Sub
	return
;End If
ENDIF111
;If UDP_RxDstPort = SNTP_LOCAL_PORT Then
	movff	UDP_RXDSTPORT,SysWORDTempA
	movff	UDP_RXDSTPORT_H,SysWORDTempA_H
	movlw	203
	movwf	SysWORDTempB,ACCESS
	movlw	195
	movwf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF112
;If UDP_RxSrcPort = SNTP_SERVER_PORT Then SNTP_ProcessReply
	movff	UDP_RXSRCPORT,SysWORDTempA
	movff	UDP_RXSRCPORT_H,SysWORDTempA_H
	movlw	123
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfsc	SysByteTempX,0,ACCESS
;If UDP_RxSrcPort = SNTP_SERVER_PORT Then SNTP_ProcessReply
	call	SNTP_PROCESSREPLY
;If UDP_RxSrcPort = SNTP_SERVER_PORT Then SNTP_ProcessReply
;Exit Sub
	return
;End If
ENDIF112
	return

;********************************************************************************

;Source: WIZ_Stack.h (1064)
FN_UDP_SEND
;As ENC28J60_UDP.h: WizSdLength bytes, already in EthFrame from UDP_DATA, to the host of ARP_Resolve
;UDP_SegLength = UDP_HEADER_LENGTH + WizSdLength
	movlw	8
	banksel	WIZSDLENGTH
	addwf	WIZSDLENGTH,W,BANKED
	banksel	UDP_SEGLENGTH
	movwf	UDP_SEGLENGTH,BANKED
	movlw	0
	banksel	WIZSDLENGTH_H
	addwfc	WIZSDLENGTH_H,W,BANKED
	banksel	UDP_SEGLENGTH_H
	movwf	UDP_SEGLENGTH_H,BANKED
;IP_BuildHeaderTo WizSdSlot, WIZ_SlotIP1, WIZ_SlotIP2, WIZ_SlotIP3, WIZ_SlotIP4, IP_PROTO_UDP, UDP_SegLength
	movff	WIZSDSLOT,IPTOSLOT
	movff	WIZ_SLOTIP1,IPTO1
	movff	WIZ_SLOTIP2,IPTO2
	movff	WIZ_SLOTIP3,IPTO3
	movff	WIZ_SLOTIP4,IPTO4
	movlw	17
	banksel	IPTOPROTO
	movwf	IPTOPROTO,BANKED
	movff	UDP_SEGLENGTH,IPTOLENGTH
	movff	UDP_SEGLENGTH_H,IPTOLENGTH_H
	banksel	0
	call	IP_BUILDHEADERTO
;EthFrame(UDP_SRCPORT) = WizSdSrcPort_H
	movffl	WIZSDSRCPORT_H,SYSETHFRAME_34
;EthFrame(UDP_SRCPORT + 1) = [byte]WizSdSrcPort
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	WIZSDSRCPORT,INDF0
;EthFrame(UDP_DSTPORT) = WizSdDstPort_H
	movffl	WIZSDDSTPORT_H,SYSETHFRAME_36
;EthFrame(UDP_DSTPORT + 1) = [byte]WizSdDstPort
	lfsr	0,ETHFRAME
	movlw	36
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	WIZSDDSTPORT,INDF0
;EthFrame(UDP_LENGTH) = UDP_SegLength_H
	movffl	UDP_SEGLENGTH_H,SYSETHFRAME_38
;EthFrame(UDP_LENGTH + 1) = [byte]UDP_SegLength
	lfsr	0,ETHFRAME
	movlw	38
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	UDP_SEGLENGTH,INDF0
;UDP_Send = ENC_Transmit(IP_Length + IP_VERHL)
	movlw	14
	banksel	IP_LENGTH
	addwf	IP_LENGTH,W,BANKED
	banksel	WIZUTLENGTH
	movwf	WIZUTLENGTH,BANKED
	movlw	0
	banksel	IP_LENGTH_H
	addwfc	IP_LENGTH_H,W,BANKED
	banksel	WIZUTLENGTH_H
	movwf	WIZUTLENGTH_H,BANKED
	banksel	0
	call	FN_ENC_TRANSMIT
	movff	ENC_TRANSMIT,UDP_SEND
;If UDP_Send Then
	banksel	UDP_SEND
	movf	UDP_SEND,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF463
;Stat_UdpSent++
	incf	STAT_UDPSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_UDPSENT_H,F,BANKED
;End If
ENDIF463
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (1007)
UDP_SETCHECKSUM
;The chip adds the UDP checksum
	return

;********************************************************************************

;Source: WIZNET_18F47Q43_W5200-8.gcb (399)
UPDATETIME
;Ask the time server, report on the console (and to syslog), restart the countdown
;SntpCountdown = SNTP_INTERVAL_S
	movlw	132
	banksel	SNTPCOUNTDOWN
	movwf	SNTPCOUNTDOWN,BANKED
	movlw	3
	movwf	SNTPCOUNTDOWN_H,BANKED
;The servers behind the name change: look it up each time. A failure leaves 0.0.0.0 (no request)
;CONSOLE_Print SNTP_HOST : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable4
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable4
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable4
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*13
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print SNTP_HOST : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;DNS_Resolve SNTP_HOST, SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4, DNS_Status, SNTP_HOST_WAIT_MS
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable4
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable4
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable4
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSDNSNAMEHANDLER
	movwf	SysDNSNAMEHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysDNSNAMEHandler_H,BANKED
	movlw	184
	banksel	DNSWAITMS
	movwf	DNSWAITMS,BANKED
	movlw	11
	movwf	DNSWAITMS_H,BANKED
;Using SYSSTRINGPARAM3*13
	banksel	0
	call	DNS_RESOLVE
	movff	DNSIP1,SNTP_SERVERIP1
	movff	DNSIP2,SNTP_SERVERIP2
	movff	DNSIP3,SNTP_SERVERIP3
	movff	DNSIP4,SNTP_SERVERIP4
	movff	DNSSTATUS,DNS_STATUS
;If DNS_Status <> DNS_RESULT_OK Then CONSOLE_Print "failed " : CONSOLE_Number DNS_Status : CONSOLE_Print " "
	banksel	DNS_STATUS
	movf	DNS_STATUS,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF16
;If DNS_Status <> DNS_RESULT_OK Then CONSOLE_Print "failed " : CONSOLE_Number DNS_Status : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable57
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable57
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable57
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	CONSOLE_PRINT
;If DNS_Status <> DNS_RESULT_OK Then CONSOLE_Print "failed " : CONSOLE_Number DNS_Status : CONSOLE_Print " "
	movff	DNS_STATUS,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;If DNS_Status <> DNS_RESULT_OK Then CONSOLE_Print "failed " : CONSOLE_Number DNS_Status : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;If DNS_Status <> DNS_RESULT_OK Then CONSOLE_Print "failed " : CONSOLE_Number DNS_Status : CONSOLE_Print " "
ENDIF16
;CONSOLE_Print "SNTP " : PrintIP SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4 : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable58
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable58
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable58
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*5
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "SNTP " : PrintIP SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4 : CONSOLE_Print " "
	movff	SNTP_SERVERIP1,PRIP1
	movff	SNTP_SERVERIP2,PRIP2
	movff	SNTP_SERVERIP3,PRIP3
	movff	SNTP_SERVERIP4,PRIP4
	call	PRINTIP
;CONSOLE_Print "SNTP " : PrintIP SNTP_ServerIP1, SNTP_ServerIP2, SNTP_ServerIP3, SNTP_ServerIP4 : CONSOLE_Print " "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable56
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable56
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable56
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;If SNTP_Request Then
	call	FN_SNTP_REQUEST
	banksel	SNTP_REQUEST
	movf	SNTP_REQUEST,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ELSE17_1
;SNTP_PrintNow
	banksel	0
	call	SNTP_PRINTNOW
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;If Syslog_Begin Then
	call	FN_SYSLOG_BEGIN
	banksel	SYSLOG_BEGIN
	movf	SYSLOG_BEGIN,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF18
;SNTP_Now
	banksel	0
	call	SNTP_NOW
;Syslog_Text "Time set "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable59
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable59
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable59
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	call	SYSLOG_TEXT
;hh:mm:ss, two digits each
;If SNTP_Hour < 10 Then Syslog_Text "0"
	movlw	10
	banksel	SNTP_HOUR
	subwf	SNTP_HOUR,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF20
;If SNTP_Hour < 10 Then Syslog_Text "0"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable60
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable60
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable60
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	SYSLOG_TEXT
;If SNTP_Hour < 10 Then Syslog_Text "0"
ENDIF20
;Syslog_Number SNTP_Hour : Syslog_Text ":"
	movff	SNTP_HOUR,SYSLOGVALUE
	banksel	SYSLOGVALUE_H
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	call	SYSLOG_NUMBER
;Syslog_Number SNTP_Hour : Syslog_Text ":"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	SYSLOG_TEXT
;If SNTP_Minute < 10 Then Syslog_Text "0"
	movlw	10
	banksel	SNTP_MINUTE
	subwf	SNTP_MINUTE,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF21
;If SNTP_Minute < 10 Then Syslog_Text "0"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable60
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable60
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable60
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	SYSLOG_TEXT
;If SNTP_Minute < 10 Then Syslog_Text "0"
ENDIF21
;Syslog_Number SNTP_Minute : Syslog_Text ":"
	movff	SNTP_MINUTE,SYSLOGVALUE
	banksel	SYSLOGVALUE_H
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	call	SYSLOG_NUMBER
;Syslog_Number SNTP_Minute : Syslog_Text ":"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable61
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable61
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable61
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	SYSLOG_TEXT
;If SNTP_Second < 10 Then Syslog_Text "0"
	movlw	10
	banksel	SNTP_SECOND
	subwf	SNTP_SECOND,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF22
;If SNTP_Second < 10 Then Syslog_Text "0"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable60
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable60
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable60
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	SYSLOG_TEXT
;If SNTP_Second < 10 Then Syslog_Text "0"
ENDIF22
;Syslog_Number SNTP_Second
	movff	SNTP_SECOND,SYSLOGVALUE
	banksel	SYSLOGVALUE_H
	clrf	SYSLOGVALUE_H,BANKED
	banksel	0
	call	SYSLOG_NUMBER
;Syslog_End
	call	SYSLOG_END
;End If
ENDIF18
;Else
	bra	ENDIF17
ELSE17_1
;An answer far from the running time (board option SNTP_MAX_STEP_S): not used, asked again in 60 s
;If SNTP_Rejected = 1 Then
	decf	SNTP_REJECTED,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF19
;CONSOLE_Print "answer rejected (" : CONSOLE_Number SNTP_Rejects : CONSOLE_Print ")" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable62
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable62
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable62
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*17
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "answer rejected (" : CONSOLE_Number SNTP_Rejects : CONSOLE_Print ")" : CONSOLE_CRLF
	movff	SNTP_REJECTS,CONVALUE
	movff	SNTP_REJECTS_H,CONVALUE_H
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;CONSOLE_Print "answer rejected (" : CONSOLE_Number SNTP_Rejects : CONSOLE_Print ")" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable63
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable63
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable63
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*1
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "answer rejected (" : CONSOLE_Number SNTP_Rejects : CONSOLE_Print ")" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;If Syslog_Begin Then
	call	FN_SYSLOG_BEGIN
	banksel	SYSLOG_BEGIN
	movf	SYSLOG_BEGIN,F,BANKED
	btfsc	STATUS,Z,ACCESS
	bra	ENDIF23
;Syslog_Text "Time answer rejected, "
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable64
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable64
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable64
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*22
	banksel	0
	call	SYSLOG_TEXT
;Syslog_Number SNTP_Rejects
	movff	SNTP_REJECTS,SYSLOGVALUE
	movff	SNTP_REJECTS_H,SYSLOGVALUE_H
	call	SYSLOG_NUMBER
;Syslog_Text " so far"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable65
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable65
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable65
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSSYSLOGTEXTHANDLER
	movwf	SysSYSLOGTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysSYSLOGTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*7
	banksel	0
	call	SYSLOG_TEXT
;Syslog_End
	call	SYSLOG_END
;End If
ENDIF23
;SntpCountdown = 60
	movlw	60
	banksel	SNTPCOUNTDOWN
	movwf	SNTPCOUNTDOWN,BANKED
	clrf	SNTPCOUNTDOWN_H,BANKED
;Exit Sub
	banksel	0
	return
;End If
ENDIF19
;CONSOLE_Print "no answer" : CONSOLE_CRLF
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable66
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable66
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable66
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*9
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "no answer" : CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;SntpCountdown = 60
	movlw	60
	banksel	SNTPCOUNTDOWN
	movwf	SNTPCOUNTDOWN,BANKED
	clrf	SNTPCOUNTDOWN_H,BANKED
;End If
ENDIF17
	banksel	0
	return

;********************************************************************************

;Source: string.h (382)
FN_VAL
;Parse SysInString, convert to word
;Stop parsing and exit on any non-number character
;Clear output value
;Val = 0
	banksel	VAL
	clrf	VAL,BANKED
	clrf	VAL_H,BANKED
;Get input length
;SysCharCount = SysInString(0)
	movff	SysSYSINSTRINGHandler,AFSR0
	movff	SysSYSINSTRINGHandler_H,AFSR0_H
	movff	INDF0,SYSCHARCOUNT
;If SysCharCount = 0 Then Exit Function
	movf	SYSCHARCOUNT,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF478
;If SysCharCount = 0 Then Exit Function
	banksel	0
	return
;If SysCharCount = 0 Then Exit Function
ENDIF478
;Parse
;For SysStringTemp = 1 to SysCharCount
;Legacy method
	clrf	SYSSTRINGTEMP,BANKED
	movlw	1
	subwf	SYSCHARCOUNT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoopEnd38
SysForLoop38
	incf	SYSSTRINGTEMP,F,BANKED
;SysStrData = SysInString(SysStringTemp)
	movf	SYSSTRINGTEMP,W,BANKED
	addwf	SysSYSINSTRINGHandler,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysSYSINSTRINGHandler_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,SYSSTRDATA
;Exit if non-digit encountered
;If SysStrData <> "," Then
	movff	SYSSTRDATA,SysBYTETempA
	movlw	44
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF480
;If SysStrData < 48 Then Exit Function
	movlw	48
	banksel	SYSSTRDATA
	subwf	SYSSTRDATA,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF482
;If SysStrData < 48 Then Exit Function
	banksel	0
	return
;If SysStrData < 48 Then Exit Function
ENDIF482
;If SysStrData > 57 Then Exit Function
	movf	SYSSTRDATA,W,BANKED
	sublw	57
	btfsc	STATUS, C,ACCESS
	bra	ENDIF483
;If SysStrData > 57 Then Exit Function
	banksel	0
	return
;If SysStrData > 57 Then Exit Function
ENDIF483
;Add to output value
;Val = Val * 10 + SysStrData - 48
	movff	VAL,SysWORDTempA
	movff	VAL_H,SysWORDTempA_H
	movlw	10
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSMULTSUB16
	banksel	SYSSTRDATA
	movf	SYSSTRDATA,W,BANKED
	addwf	SysWORDTempX,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	SysWORDTempX_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	48
	subwf	SysTemp1,W,BANKED
	movwf	VAL,BANKED
	movlw	0
	subwfb	SysTemp1_H,W,BANKED
	movwf	VAL_H,BANKED
;End If
ENDIF480
;Next
	banksel	SYSCHARCOUNT
	movf	SYSCHARCOUNT,W,BANKED
	subwf	SYSSTRINGTEMP,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop38
SysForLoopEnd38
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (249)
FN_WIZ5200_BURST
;Wiz2BuCount, shortened to the room left before the end of the 2 KB buffer
;Dim Wiz2Room As Word
;Wiz2Room = 2048 - (Wiz2BuPtr And 0x07FF)
	movff	WIZ2BUPTR,SysTemp1
	movlw	7
	banksel	WIZ2BUPTR_H
	andwf	WIZ2BUPTR_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	movf	SysTemp1,W,BANKED
	sublw	0
	movwf	WIZ2ROOM,BANKED
	movlw	8
	movwf	SysTemp3,BANKED
	movf	SysTemp1_H,W,BANKED
	subwfb	SysTemp3,W,BANKED
	movwf	WIZ2ROOM_H,BANKED
;If Wiz2BuCount > Wiz2Room Then Wiz2BuCount = Wiz2Room
	movff	WIZ2BUCOUNT,SysWORDTempB
	movff	WIZ2BUCOUNT_H,SysWORDTempB_H
	movff	WIZ2ROOM,SysWORDTempA
	movff	WIZ2ROOM_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF468
;If Wiz2BuCount > Wiz2Room Then Wiz2BuCount = Wiz2Room
	movff	WIZ2ROOM,WIZ2BUCOUNT
	movff	WIZ2ROOM_H,WIZ2BUCOUNT_H
;If Wiz2BuCount > Wiz2Room Then Wiz2BuCount = Wiz2Room
ENDIF468
;WIZ5200_Burst = Wiz2BuCount
	movff	WIZ2BUCOUNT,WIZ5200_BURST
	movff	WIZ2BUCOUNT_H,WIZ5200_BURST_H
	return

;********************************************************************************

;Source: WIZ_Driver.h (200)
WIZ5200_HEADER
;W5200 frame: address (2), write bit + 15-bit length (2). Socket registers 0x4000 + n x 0x100; TX 0x8000 /
;RX 0xC000 + n x 0x800, the pointer within the 2 KB
;Dim Wiz2Addr As Word
;Dim Wiz2Byte, Wiz2Junk As Byte
;Wiz2Addr = Wiz2Off
	movff	WIZ2OFF,WIZ2ADDR
	movff	WIZ2OFF_H,WIZ2ADDR_H
;If Wiz2Blk = WIZ_BLK_REG Then Wiz2Addr_H = 0x40 + Wiz2Sock
	banksel	WIZ2BLK
	decf	WIZ2BLK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF464
;If Wiz2Blk = WIZ_BLK_REG Then Wiz2Addr_H = 0x40 + Wiz2Sock
	movlw	64
	addwf	WIZ2SOCK,W,BANKED
	movwf	WIZ2ADDR_H,BANKED
;If Wiz2Blk = WIZ_BLK_REG Then Wiz2Addr_H = 0x40 + Wiz2Sock
ENDIF464
;If Wiz2Blk = WIZ_BLK_TX Then
	movlw	2
	subwf	WIZ2BLK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF465
;Wiz2Addr = Wiz2Off And 0x07FF
	movff	WIZ2OFF,WIZ2ADDR
	movlw	7
	andwf	WIZ2OFF_H,W,BANKED
	movwf	WIZ2ADDR_H,BANKED
;Wiz2Addr_H = Wiz2Addr_H + 0x80 + Wiz2Sock * 8
	movf	WIZ2SOCK,W,BANKED
	mullw	8
	movlw	128
	addwf	WIZ2ADDR_H,W,BANKED
	movwf	SysTemp3,BANKED
	movf	PRODL,W,ACCESS
	addwf	SysTemp3,W,BANKED
	movwf	WIZ2ADDR_H,BANKED
;End If
ENDIF465
;If Wiz2Blk = WIZ_BLK_RX Then
	movlw	3
	subwf	WIZ2BLK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF466
;Wiz2Addr = Wiz2Off And 0x07FF
	movff	WIZ2OFF,WIZ2ADDR
	movlw	7
	andwf	WIZ2OFF_H,W,BANKED
	movwf	WIZ2ADDR_H,BANKED
;Wiz2Addr_H = Wiz2Addr_H + 0xC0 + Wiz2Sock * 8
	movf	WIZ2SOCK,W,BANKED
	mullw	8
	movlw	192
	addwf	WIZ2ADDR_H,W,BANKED
	movwf	SysTemp3,BANKED
	movf	PRODL,W,ACCESS
	addwf	SysTemp3,W,BANKED
	movwf	WIZ2ADDR_H,BANKED
;End If
ENDIF466
;WIZ_CS = 0
	bcf	LATA,5,ACCESS
;HWSPITransfer Wiz2Addr_H, Wiz2Junk
	movff	WIZ2ADDR_H,SPITXDATA
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZ2JUNK
;HWSPITransfer [byte]Wiz2Addr, Wiz2Junk
	movff	WIZ2ADDR,SPITXDATA
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZ2JUNK
;Write bit 7, then the 15-bit length
;Wiz2Byte = Wiz2Len_H And 0x7F
	movlw	127
	banksel	WIZ2LEN_H
	andwf	WIZ2LEN_H,W,BANKED
	movwf	WIZ2BYTE,BANKED
;If Wiz2Rw = 1 Then Wiz2Byte = Wiz2Byte Or 0x80
	decf	WIZ2RW,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF467
;If Wiz2Rw = 1 Then Wiz2Byte = Wiz2Byte Or 0x80
	movlw	128
	iorwf	WIZ2BYTE,F,BANKED
;If Wiz2Rw = 1 Then Wiz2Byte = Wiz2Byte Or 0x80
ENDIF467
;HWSPITransfer Wiz2Byte, Wiz2Junk
	movff	WIZ2BYTE,SPITXDATA
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZ2JUNK
;HWSPITransfer [byte]Wiz2Len, Wiz2Junk
	movff	WIZ2LEN,SPITXDATA
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZ2JUNK
	return

;********************************************************************************

;Source: WIZ_Driver.h (237)
FN_WIZ_BURST
;How many of WizBuCount buffer bytes at pointer WizBuPtr one burst may move: a W5200 burst does not wrap, so it
;stops at the end of the 2 KB buffer; the W5500 wraps by itself
;WIZ_Burst = WizBuCount
	movff	WIZBUCOUNT,WIZ_BURST
	movff	WIZBUCOUNT_H,WIZ_BURST_H
;WIZ_Burst = WIZ5200_Burst(WizBuPtr, WizBuCount)
	movff	WIZBUPTR,WIZ2BUPTR
	movff	WIZBUPTR_H,WIZ2BUPTR_H
	movff	WIZBUCOUNT,WIZ2BUCOUNT
	movff	WIZBUCOUNT_H,WIZ2BUCOUNT_H
	rcall	FN_WIZ5200_BURST
	movff	WIZ5200_BURST,WIZ_BURST
	movff	WIZ5200_BURST_H,WIZ_BURST_H
	return

;********************************************************************************

;Source: WIZ_Driver.h (429)
FN_WIZ_CHECKALIVE
;1 = the chip still holds our set-up. A reset of the chip on its own (a dip on its supply, a glitch on RESET)
;clears the MAC address, the IP address, mask, gateway and every socket while the PIC runs on: the board then
;answers nothing (no ARP, no ping, no TCP) until the chip is set up again. Seen on the W5200 board 20/11/2026:
;MAC 00:00:00:00:00:00, IP 0.0.0.0, while the version register and the link still read correctly. The
;fingerprint is the MAC address's last byte, which WIZ_Init writes and a chip reset clears to 0
;WIZ_CheckAlive = 0
	banksel	WIZ_CHECKALIVE
	clrf	WIZ_CHECKALIVE,BANKED
;If WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SHAR + 5) <> MY_MAC6 Then Exit Function
	clrf	WIZRDSOCK,BANKED
	clrf	WIZRDBLK,BANKED
	movlw	14
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	call	FN_WIZ_READ
	movlw	8
	banksel	WIZ_READ
	subwf	WIZ_READ,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF146
;If WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SHAR + 5) <> MY_MAC6 Then Exit Function
	banksel	0
	return
;If WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SHAR + 5) <> MY_MAC6 Then Exit Function
ENDIF146
;WIZ_CheckAlive = 1
	movlw	1
	movwf	WIZ_CHECKALIVE,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (480)
WIZ_COMMAND
;Give the command, then wait until the chip has taken it (Sn_CR reads 0 again; at most about 10 ms)
;Dim WizCmdWait As Byte
;WIZ_Write WizCmdSock, WIZ_BLK_REG, WIZ_SN_CR, WizCmd
	movff	WIZCMDSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	1
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZCMD,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;For WizCmdWait = 1 To 100
;Legacy method
	banksel	WIZCMDWAIT
	clrf	WIZCMDWAIT,BANKED
SysForLoop9
	incf	WIZCMDWAIT,F,BANKED
;If WIZ_Read(WizCmdSock, WIZ_BLK_REG, WIZ_SN_CR) = 0 Then Exit For
	movff	WIZCMDSOCK,WIZRDSOCK
	movlw	1
	banksel	WIZRDBLK
	movwf	WIZRDBLK,BANKED
	movlw	1
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	call	FN_WIZ_READ
	banksel	WIZ_READ
	movf	WIZ_READ,F,BANKED
	btfsc	STATUS, Z,ACCESS
;If WIZ_Read(WizCmdSock, WIZ_BLK_REG, WIZ_SN_CR) = 0 Then Exit For
	bra	SysForLoopEnd9
;If WIZ_Read(WizCmdSock, WIZ_BLK_REG, WIZ_SN_CR) = 0 Then Exit For
;Wait 100 us
	movlw	2
	movwf	DELAYTEMP2,ACCESS
DelayUSO1
	clrf	DELAYTEMP,ACCESS
DelayUS1
	decfsz	DELAYTEMP,F,ACCESS
	bra	DelayUS1
	decfsz	DELAYTEMP2,F,ACCESS
	bra	DelayUSO1
	movlw	19
	movwf	DELAYTEMP,ACCESS
DelayUS2
	decfsz	DELAYTEMP,F,ACCESS
	bra	DelayUS2
;Next
	movlw	100
	banksel	WIZCMDWAIT
	subwf	WIZCMDWAIT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop9
SysForLoopEnd9
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (724)
FN_WIZ_CONNOF
;The libraries' TCP connection for a socket: both web sockets are connection 0
;WIZ_ConnOf = WizCoSock
	movff	WIZCOSOCK,WIZ_CONNOF
;If WizCoSock = WIZ_SOCK_WEB2 Then WIZ_ConnOf = 0
	movlw	3
	banksel	WIZCOSOCK
	subwf	WIZCOSOCK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF89
;If WizCoSock = WIZ_SOCK_WEB2 Then WIZ_ConnOf = 0
	banksel	WIZ_CONNOF
	clrf	WIZ_CONNOF,BANKED
;If WizCoSock = WIZ_SOCK_WEB2 Then WIZ_ConnOf = 0
ENDIF89
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (1137)
WIZ_ECHOSERVICE
;Each datagram to port 7 goes back to its sender (data cut at the end of EthFrame)
;Dim WizEcSize, WizEcLength, WizEcRead, WizEcPort As Word
;Dim WizEcWait, WizEcIr As Byte
;If WIZ_Status(WIZ_SOCKET_ECHO) <> WIZ_SOCK_UDP Then
	movlw	5
	banksel	WIZSTSOCK
	movwf	WIZSTSOCK,BANKED
	banksel	0
	call	FN_WIZ_STATUS
	movlw	34
	banksel	WIZ_STATUS
	subwf	WIZ_STATUS,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF116
;WIZ_Open WIZ_SOCKET_ECHO, WIZ_MODE_UDP, STACK_UDP_ECHO_PORT
	movlw	5
	banksel	WIZOPSOCK
	movwf	WIZOPSOCK,BANKED
	movlw	2
	movwf	WIZOPMODE,BANKED
	movlw	7
	movwf	WIZOPPORT,BANKED
	clrf	WIZOPPORT_H,BANKED
	banksel	0
	rcall	WIZ_OPEN
;Exit Sub
	return
;End If
ENDIF116
;WizEcSize = WIZ_RxSize(WIZ_SOCKET_ECHO)
	movlw	5
	movwf	WIZRSSOCK,BANKED
	banksel	0
	call	FN_WIZ_RXSIZE
	movff	WIZ_RXSIZE,WIZECSIZE
	movff	WIZ_RXSIZE_H,WIZECSIZE_H
;If WizEcSize < 8 Then Exit Sub
	movff	WIZECSIZE,SysWORDTempA
	movff	WIZECSIZE_H,SysWORDTempA_H
	movlw	8
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
;If WizEcSize < 8 Then Exit Sub
	return
;If WizEcSize < 8 Then Exit Sub
;WIZ_RxRead WIZ_SOCKET_ECHO, IP_SRC, 4
	movlw	5
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	26
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	4
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;WIZ_RxRead WIZ_SOCKET_ECHO, UDP_SRCPORT, 2
	movlw	5
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	34
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	2
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;WIZ_RxRead WIZ_SOCKET_ECHO, UDP_LENGTH, 2
	movlw	5
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	38
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	2
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;WizEcLength_H = EthFrame(UDP_LENGTH) : [byte]WizEcLength = EthFrame(UDP_LENGTH + 1)
	movffl	SYSETHFRAME_38,WIZECLENGTH_H
;WizEcLength_H = EthFrame(UDP_LENGTH) : [byte]WizEcLength = EthFrame(UDP_LENGTH + 1)
	lfsr	0,ETHFRAME
	movlw	38
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZECLENGTH
;WizEcPort_H = EthFrame(UDP_SRCPORT) : [byte]WizEcPort = EthFrame(UDP_SRCPORT + 1)
	movffl	SYSETHFRAME_34,WIZECPORT_H
;WizEcPort_H = EthFrame(UDP_SRCPORT) : [byte]WizEcPort = EthFrame(UDP_SRCPORT + 1)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZECPORT
;WizEcRead = WizEcLength
	movff	WIZECLENGTH,WIZECREAD
	movff	WIZECLENGTH_H,WIZECREAD_H
;If WizEcRead > ETH_BUFFER_SIZE - UDP_DATA Then WizEcRead = ETH_BUFFER_SIZE - UDP_DATA
	movff	WIZECREAD,SysWORDTempB
	movff	WIZECREAD_H,SysWORDTempB_H
	movlw	46
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF118
;If WizEcRead > ETH_BUFFER_SIZE - UDP_DATA Then WizEcRead = ETH_BUFFER_SIZE - UDP_DATA
	movlw	46
	banksel	WIZECREAD
	movwf	WIZECREAD,BANKED
	movlw	2
	movwf	WIZECREAD_H,BANKED
;If WizEcRead > ETH_BUFFER_SIZE - UDP_DATA Then WizEcRead = ETH_BUFFER_SIZE - UDP_DATA
ENDIF118
;If WizEcRead > 0 Then WIZ_RxRead WIZ_SOCKET_ECHO, UDP_DATA, WizEcRead
	movff	WIZECREAD,SysWORDTempB
	movff	WIZECREAD_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF119
;If WizEcRead > 0 Then WIZ_RxRead WIZ_SOCKET_ECHO, UDP_DATA, WizEcRead
	movlw	5
	banksel	WIZRXSOCK
	movwf	WIZRXSOCK,BANKED
	movlw	42
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movff	WIZECREAD,WIZRXCOUNT
	movff	WIZECREAD_H,WIZRXCOUNT_H
	banksel	0
	call	WIZ_RXREAD
;If WizEcRead > 0 Then WIZ_RxRead WIZ_SOCKET_ECHO, UDP_DATA, WizEcRead
ENDIF119
;If WizEcLength > WizEcRead Then WIZ_RxDiscard WIZ_SOCKET_ECHO, WizEcLength - WizEcRead
	movff	WIZECLENGTH,SysWORDTempB
	movff	WIZECLENGTH_H,SysWORDTempB_H
	movff	WIZECREAD,SysWORDTempA
	movff	WIZECREAD_H,SysWORDTempA_H
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF120
;If WizEcLength > WizEcRead Then WIZ_RxDiscard WIZ_SOCKET_ECHO, WizEcLength - WizEcRead
	movlw	5
	banksel	WIZRDSOCK
	movwf	WIZRDSOCK,BANKED
	banksel	WIZECREAD
	movf	WIZECREAD,W,BANKED
	subwf	WIZECLENGTH,W,BANKED
	banksel	WIZRDCOUNT
	movwf	WIZRDCOUNT,BANKED
	banksel	WIZECREAD_H
	movf	WIZECREAD_H,W,BANKED
	subwfb	WIZECLENGTH_H,W,BANKED
	banksel	WIZRDCOUNT_H
	movwf	WIZRDCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXDISCARD
;If WizEcLength > WizEcRead Then WIZ_RxDiscard WIZ_SOCKET_ECHO, WizEcLength - WizEcRead
ENDIF120
;Back to the sender
;WIZ_Write WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_DIPR, EthFrame(IP_SRC)
	movlw	5
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	12
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movffl	SYSETHFRAME_26,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_DIPR + 1, EthFrame(IP_SRC + 1)
	movlw	5
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	13
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_DIPR + 2, EthFrame(IP_SRC + 2)
	movlw	5
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	14
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	2
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_DIPR + 3, EthFrame(IP_SRC + 3)
	movlw	5
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	15
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	3
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write16 WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_DPORT, WizEcPort
	movlw	5
	banksel	WIZW16SOCK
	movwf	WIZW16SOCK,BANKED
	movlw	1
	movwf	WIZW16BLK,BANKED
	movlw	16
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movff	WIZECPORT,WIZW16DATA
	movff	WIZECPORT_H,WIZW16DATA_H
	banksel	0
	call	WIZ_WRITE16
;If WizEcRead = 0 Then Exit Sub
	movff	WIZECREAD,SysWORDTempA
	movff	WIZECREAD_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfsc	SysByteTempX,0,ACCESS
;If WizEcRead = 0 Then Exit Sub
	return
;If WizEcRead = 0 Then Exit Sub
;WIZ_TxWrite WIZ_SOCKET_ECHO, UDP_DATA, WizEcRead
	movlw	5
	banksel	WIZTXSOCK
	movwf	WIZTXSOCK,BANKED
	movlw	42
	movwf	WIZTXFROM,BANKED
	clrf	WIZTXFROM_H,BANKED
	movff	WIZECREAD,WIZTXCOUNT
	movff	WIZECREAD_H,WIZTXCOUNT_H
	banksel	0
	call	WIZ_TXWRITE
;WIZ_Command WIZ_SOCKET_ECHO, WIZ_CMD_SEND
	movlw	5
	banksel	WIZCMDSOCK
	movwf	WIZCMDSOCK,BANKED
	movlw	32
	movwf	WIZCMD,BANKED
	banksel	0
	rcall	WIZ_COMMAND
;For WizEcWait = 1 To 100
;Legacy method
	banksel	WIZECWAIT
	clrf	WIZECWAIT,BANKED
SysForLoop5
	incf	WIZECWAIT,F,BANKED
;WizEcIr = WIZ_Read(WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_IR)
	movlw	5
	banksel	WIZRDSOCK
	movwf	WIZRDSOCK,BANKED
	movlw	1
	movwf	WIZRDBLK,BANKED
	movlw	2
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	call	FN_WIZ_READ
	movff	WIZ_READ,WIZECIR
;If (WizEcIr And (WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT)) <> 0 Then Exit For
	movlw	24
	banksel	WIZECIR
	andwf	WIZECIR,W,BANKED
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
;If (WizEcIr And (WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT)) <> 0 Then Exit For
	bra	SysForLoopEnd5
;If (WizEcIr And (WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT)) <> 0 Then Exit For
;Wait 10 ms
	movlw	10
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	call	Delay_MS
;Next
	movlw	100
	banksel	WIZECWAIT
	subwf	WIZECWAIT,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop5
SysForLoopEnd5
;WIZ_Write WIZ_SOCKET_ECHO, WIZ_BLK_REG, WIZ_SN_IR, WIZ_IR_SENDOK Or WIZ_IR_TIMEOUT
	movlw	5
	banksel	WIZWRSOCK
	movwf	WIZWRSOCK,BANKED
	movlw	1
	movwf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	24
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;If (WizEcIr And WIZ_IR_SENDOK) <> 0 Then Stat_UdpSent++
	movlw	16
	banksel	WIZECIR
	andwf	WIZECIR,W,BANKED
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF124
;If (WizEcIr And WIZ_IR_SENDOK) <> 0 Then Stat_UdpSent++
	banksel	STAT_UDPSENT
	incf	STAT_UDPSENT,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	STAT_UDPSENT_H,F,BANKED
;If (WizEcIr And WIZ_IR_SENDOK) <> 0 Then Stat_UdpSent++
ENDIF124
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (1261)
WIZ_ICMPCHECKSUM
;The Internet checksum of the ICMP message at EthFrame(IP_DATA), WizCkLength bytes, into its checksum field
;Dim WizCkSum As Long
;Dim WizCkIndex, WizCkWord As Word
;WizCkSum = 0
	banksel	WIZCKSUM
	clrf	WIZCKSUM,BANKED
	clrf	WIZCKSUM_H,BANKED
	clrf	WIZCKSUM_U,BANKED
	clrf	WIZCKSUM_E,BANKED
;For WizCkIndex = 0 To WizCkLength - 1 Step 2
	clrf	WIZCKINDEX,BANKED
	clrf	WIZCKINDEX_H,BANKED
SysForLoop8
;Init SysForLoopStep7 :#0
	movlw	2
	movwf	SysForLoopStep7,BANKED
	clrf	SysForLoopStep7_H,BANKED
;WizCkWord_H = EthFrame(IP_DATA + WizCkIndex)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movf	WIZCKINDEX,W,BANKED
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movf	WIZCKINDEX_H,W,BANKED
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZCKWORD_H
;[byte]WizCkWord = 0
	clrf	WIZCKWORD,BANKED
;If WizCkIndex + 1 < WizCkLength Then [byte]WizCkWord = EthFrame(IP_DATA + WizCkIndex + 1)
	movlw	1
	addwf	WIZCKINDEX,W,BANKED
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	WIZCKINDEX_H,W,BANKED
	movwf	SysTemp2_H,BANKED
	movff	SysTemp2,SysWORDTempA
	movff	SysTemp2_H,SysWORDTempA_H
	movff	WIZCKLENGTH,SysWORDTempB
	movff	WIZCKLENGTH_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF135
;If WizCkIndex + 1 < WizCkLength Then [byte]WizCkWord = EthFrame(IP_DATA + WizCkIndex + 1)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movf	WIZCKINDEX,W,BANKED
	addwf	SysTemp2,W,BANKED
	movwf	SysTemp1,BANKED
	movf	WIZCKINDEX_H,W,BANKED
	addwfc	SysTemp2_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZCKWORD
;If WizCkIndex + 1 < WizCkLength Then [byte]WizCkWord = EthFrame(IP_DATA + WizCkIndex + 1)
ENDIF135
;WizCkSum = WizCkSum + WizCkWord
	banksel	WIZCKWORD
	movf	WIZCKWORD,W,BANKED
	addwf	WIZCKSUM,F,BANKED
	movf	WIZCKWORD_H,W,BANKED
	addwfc	WIZCKSUM_H,F,BANKED
	movlw	0
	addwfc	WIZCKSUM_U,F,BANKED
	movlw	0
	addwfc	WIZCKSUM_E,F,BANKED
;Next
;Integer negative Step Handler in For-next statement
	btfss	SYSFORLOOPSTEP7_H,7,BANKED
	bra	ELSE136_1
;Set SysForLoopABsValue to -StepValue :#1 
	comf	SYSFORLOOPSTEP7,W,BANKED
	movwf	SysForLoopABsValue8,BANKED
	comf	SYSFORLOOPSTEP7_H,W,BANKED
	movwf	SysForLoopABsValue8_H,BANKED
	incf	SysForLoopABsValue8,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	SysForLoopABsValue8_H,F,BANKED
;IF ( WIZCKINDEX - WIZCKLENGTH-1) } [WORD]SysForLoopABsValue8 THEN  :#1n 
	movf	WIZCKLENGTH,W,BANKED
	subwf	WIZCKINDEX,W,BANKED
	movwf	SysTemp2,BANKED
	movf	WIZCKLENGTH_H,W,BANKED
	subwfb	WIZCKINDEX_H,W,BANKED
	movwf	SysTemp2_H,BANKED
	movlw	1
	subwf	SysTemp2,W,BANKED
	movwf	SysTemp1,BANKED
	movlw	0
	subwfb	SysTemp2_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SysWORDTempA
	movff	SysTemp1_H,SysWORDTempA_H
	movff	SYSFORLOOPABSVALUE8,SysWORDTempB
	movff	SYSFORLOOPABSVALUE8_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF137
;Set LoopVar to LoopVar + StepValue where StepValue is a negative value
	banksel	SYSFORLOOPSTEP7
	movf	SysForLoopStep7,W,BANKED
	addwf	WIZCKINDEX,F,BANKED
	movf	SysForLoopStep7_H,W,BANKED
	addwfc	WIZCKINDEX_H,F,BANKED
	bra	SysForLoop8
;END IF
ENDIF137
	bra	ENDIF136
ELSE136_1
;Integer positive Step Handler in For-next statement
;IF ([WORD]WIZCKLENGTH-1 - [WORD]WIZCKINDEX) } [WORD]SysForLoopStep7 THEN :#1p 
	movlw	1
	subwf	WIZCKLENGTH,W,BANKED
	movwf	SysTemp2,BANKED
	movlw	0
	subwfb	WIZCKLENGTH_H,W,BANKED
	movwf	SysTemp2_H,BANKED
	movf	WIZCKINDEX,W,BANKED
	subwf	SysTemp2,W,BANKED
	movwf	SysTemp1,BANKED
	movf	WIZCKINDEX_H,W,BANKED
	subwfb	SysTemp2_H,W,BANKED
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SysWORDTempA
	movff	SysTemp1_H,SysWORDTempA_H
	movff	SYSFORLOOPSTEP7,SysWORDTempB
	movff	SYSFORLOOPSTEP7_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF138
;Set LoopVar to LoopVar + StepValue where StepValue is a positive value
	banksel	SYSFORLOOPSTEP7
	movf	SysForLoopStep7,W,BANKED
	addwf	WIZCKINDEX,F,BANKED
	movf	SysForLoopStep7_H,W,BANKED
	addwfc	WIZCKINDEX_H,F,BANKED
	bra	SysForLoop8
;END IF
ENDIF138
;END IF
ENDIF136
SysForLoopEnd8
;Do While WizCkSum > 0xFFFF
SysDoLoop_S5
	movff	wizcksum,SysLONGTempB
	movff	wizcksum_H,SysLONGTempB_H
	movff	wizcksum_U,SysLONGTempB_U
	movff	wizcksum_E,SysLONGTempB_E
	setf	SysLONGTempA,ACCESS
	setf	SysLONGTempA_H,ACCESS
	clrf	SysLONGTempA_U,ACCESS
	clrf	SysLONGTempA_E,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN32
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E5
;WizCkSum = (WizCkSum And 0xFFFF) + FnLSR(WizCkSum, 16)
	movff	WIZCKSUM,SYSLONGTEMPB
	movff	WIZCKSUM_H,SYSLONGTEMPB_H
	movff	WIZCKSUM_U,SYSLONGTEMPB_U
	movff	WIZCKSUM_E,SYSLONGTEMPB_E
	movlw	16
	banksel	NUMBITS
	movwf	NUMBITS,BANKED
	banksel	0
	call	FN_FNLSR287
	movff	WIZCKSUM,SysTemp1
	movff	WIZCKSUM_H,SysTemp1_H
	banksel	SYSTEMP1_U
	clrf	SysTemp1_U,BANKED
	clrf	SysTemp1_E,BANKED
	banksel	SYSFNLSRLONG
	movf	SYSFNLSRLONG,W,BANKED
	banksel	SYSTEMP1
	addwf	SysTemp1,W,BANKED
	movwf	WIZCKSUM,BANKED
	banksel	SYSFNLSRLONG_H
	movf	SYSFNLSRLONG_H,W,BANKED
	banksel	SYSTEMP1_H
	addwfc	SysTemp1_H,W,BANKED
	movwf	WIZCKSUM_H,BANKED
	banksel	SYSFNLSRLONG_U
	movf	SYSFNLSRLONG_U,W,BANKED
	banksel	SYSTEMP1_U
	addwfc	SysTemp1_U,W,BANKED
	movwf	WIZCKSUM_U,BANKED
	banksel	SYSFNLSRLONG_E
	movf	SYSFNLSRLONG_E,W,BANKED
	banksel	SYSTEMP1_E
	addwfc	SysTemp1_E,W,BANKED
	movwf	WIZCKSUM_E,BANKED
;Loop
	bra	SysDoLoop_S5
SysDoLoop_E5
;WizCkWord = WizCkSum
	movff	WIZCKSUM,WIZCKWORD
	movff	WIZCKSUM_H,WIZCKWORD_H
;WizCkWord = WizCkWord Xor 0xFFFF
	movlw	255
	banksel	WIZCKWORD
	xorwf	WIZCKWORD,F,BANKED
	movlw	255
	xorwf	WIZCKWORD_H,F,BANKED
;EthFrame(IP_DATA + 2) = WizCkWord_H
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	2
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	WIZCKWORD_H,INDF0
;EthFrame(IP_DATA + 3) = [byte]WizCkWord
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp2,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp2_H,BANKED
	movlw	3
	addwf	SysTemp2,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp2_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	WIZCKWORD,INDF0
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (334)
FN_WIZ_INIT
;Hardware reset, version check, then MAC, mask, gateway and IP from the program's constants. 0 = no chip
;WIZ_Init = 0
	banksel	WIZ_INIT
	clrf	WIZ_INIT,BANKED
;Dir WIZ_CS Out
	bcf	TRISA,5,ACCESS
;Dir WIZ_RESET Out
	bcf	TRISB,4,ACCESS
;Dir WIZ_SCK Out
	bcf	TRISB,1,ACCESS
;Dir WIZ_DO Out
	bcf	TRISB,3,ACCESS
;Dir WIZ_DI In
	bsf	TRISB,0,ACCESS
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
;Both chips take SPI mode 0
;SPIMode WIZ_SPI_SPEED, 0
	movlw	12
	banksel	SPICURRENTMODE
	movwf	SPICURRENTMODE,BANKED
	clrf	SPICLOCKMODE,BANKED
	banksel	0
	call	SPIMODE489
;Reset low 2 ms, then time for the chip's PLL to start
;WIZ_RESET = 0
	bcf	LATB,4,ACCESS
;Wait 2 ms
	movlw	2
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	call	Delay_MS
;WIZ_RESET = 1
	bsf	LATB,4,ACCESS
;Wait 200 ms
	movlw	200
	movwf	SysWaitTempMS,ACCESS
	clrf	SysWaitTempMS_H,ACCESS
	call	Delay_MS
;Find (or check) the chip by its version register. 0x00 or 0xFF: no answer on MISO (wiring, power, CS, W5200
;PWDN). The W5200 is asked first: its frame (address, read + length 1) is a valid read on a W5500 too (address,
;control byte 0 = common registers, read; the W5500 ends a frame when CS goes high), which there returns PHAR
;(0 after reset), not 3. The other way round, the W5500 frame is a zero-length read to a W5200, after which it
;did not answer the W5200 frame either (05/11/2026)
;The readings, for the console report when no chip answers
;Dim WizProbe5200, WizProbe5500 As Byte
;WizProbe5200 = 0
	banksel	WIZPROBE5200
	clrf	WIZPROBE5200,BANKED
;WizProbe5500 = 0
	clrf	WIZPROBE5500,BANKED
;WIZ_Model = 0
	clrf	WIZ_MODEL,BANKED
	clrf	WIZ_MODEL_H,BANKED
;W5200: VERSIONR 0x001F = 0x03 (WIZ_Model 5200 makes the detecting build use W5200 frames)
;WIZ_Model = 5200
	movlw	80
	movwf	WIZ_MODEL,BANKED
	movlw	20
	movwf	WIZ_MODEL_H,BANKED
;WIZ_ChipVersion = WIZ_Read(0, WIZ_BLK_COMMON, WIZ5200_VERSIONR)
	clrf	WIZRDSOCK,BANKED
	clrf	WIZRDBLK,BANKED
	movlw	31
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	movff	WIZ_READ,WIZ_CHIPVERSION
;WizProbe5200 = WIZ_ChipVersion
	movff	WIZ_CHIPVERSION,WIZPROBE5200
;If WIZ_ChipVersion <> WIZ5200_VERSION Then WIZ_Model = 0
	movlw	3
	banksel	WIZ_CHIPVERSION
	subwf	WIZ_CHIPVERSION,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF144
;If WIZ_ChipVersion <> WIZ5200_VERSION Then WIZ_Model = 0
	clrf	WIZ_MODEL,BANKED
	clrf	WIZ_MODEL_H,BANKED
;If WIZ_ChipVersion <> WIZ5200_VERSION Then WIZ_Model = 0
ENDIF144
;If WIZ_Model = 0 Then
	movff	WIZ_MODEL,SysWORDTempA
	movff	WIZ_MODEL_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF145
;No chip: say what each question returned (W5200 wants 0x03, W5500 0x04; 0x00 / 0xFF = no answer on MISO)
;CONSOLE_Print "WIZnet: no chip found"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable105
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable105
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable105
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*21
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  W5200 version 0x" : CONSOLE_Print hex(WizProbe5200) : CONSOLE_Print " (wants 03)"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable106
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable106
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable106
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*18
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  W5200 version 0x" : CONSOLE_Print hex(WizProbe5200) : CONSOLE_Print " (wants 03)"
	movff	WIZPROBE5200,SYSVALTEMP
	call	FN__HEXPICAS
	movlw	low _HEXPICAS
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high _HEXPICAS
	movwf	SysCONTEXTHandler_H,BANKED
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_Print "  W5200 version 0x" : CONSOLE_Print hex(WizProbe5200) : CONSOLE_Print " (wants 03)"
	lfsr	1,SYSSTRINGPARAM3
	movlw	low StringTable107
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable107
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable107
	movwf	TBLPTRU,ACCESS
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM3
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM3
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM3*11
	banksel	0
	call	CONSOLE_PRINT
;CONSOLE_CRLF
	movlw	1
	movwf	CONLINES,ACCESS
	call	CONSOLE_CRLF
;Exit Function
	return
;End If
ENDIF145
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SHAR, MY_MAC1
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	9
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	clrf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SHAR + 1, MY_MAC2
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	10
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	30
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SHAR + 2, MY_MAC3
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	11
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	192
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SHAR + 3, MY_MAC4
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	12
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	clrf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SHAR + 4, MY_MAC5
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	13
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	clrf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SHAR + 5, MY_MAC6
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	14
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	8
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_SetMask IP_NETMASK1, IP_NETMASK2, IP_NETMASK3, IP_NETMASK4
	banksel	WIZMASK1
	setf	WIZMASK1,BANKED
	setf	WIZMASK2,BANKED
	setf	WIZMASK3,BANKED
	clrf	WIZMASK4,BANKED
	banksel	0
	call	WIZ_SETMASK
;WIZ_SetGateway IP_GATEWAY1, IP_GATEWAY2, IP_GATEWAY3, IP_GATEWAY4
	movlw	192
	banksel	WIZGW1
	movwf	WIZGW1,BANKED
	movlw	168
	movwf	WIZGW2,BANKED
	clrf	WIZGW3,BANKED
	movlw	250
	movwf	WIZGW4,BANKED
	banksel	0
	call	WIZ_SETGATEWAY
;WIZ_SetIP MY_IP1, MY_IP2, MY_IP3, MY_IP4
	movlw	192
	banksel	WIZIP1
	movwf	WIZIP1,BANKED
	movlw	168
	movwf	WIZIP2,BANKED
	clrf	WIZIP3,BANKED
	movlw	121
	movwf	WIZIP4,BANKED
	banksel	0
	call	WIZ_SETIP
;WIZ_Init = 1
	movlw	1
	banksel	WIZ_INIT
	movwf	WIZ_INIT,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (440)
FN_WIZ_LINKISUP
;1 = link up: W5200 PSTATUS bit 5, W5500 PHYCFGR bit 0
;Dim WizLkReg As Byte
;WIZ_LinkIsUp = 0
	banksel	WIZ_LINKISUP
	clrf	WIZ_LINKISUP,BANKED
;WizLkReg = WIZ_LinkRegister
	banksel	0
	rcall	FN_WIZ_LINKREGISTER
	movff	WIZ_LINKREGISTER,WIZLKREG
;If (WizLkReg And 0x20) <> 0 Then WIZ_LinkIsUp = 1
	movlw	32
	banksel	WIZLKREG
	andwf	WIZLKREG,W,BANKED
	movwf	SysTemp3,BANKED
	movff	SysTemp3,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF147
;If (WizLkReg And 0x20) <> 0 Then WIZ_LinkIsUp = 1
	movlw	1
	banksel	WIZ_LINKISUP
	movwf	WIZ_LINKISUP,BANKED
;If (WizLkReg And 0x20) <> 0 Then WIZ_LinkIsUp = 1
ENDIF147
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (460)
FN_WIZ_LINKREGISTER
;The chip's link register as it reads: W5200 PSTATUS, W5500 PHYCFGR
;WIZ_LinkRegister = WIZ_Read(0, WIZ_BLK_COMMON, WIZ5200_PSTATUS)
	banksel	WIZRDSOCK
	clrf	WIZRDSOCK,BANKED
	clrf	WIZRDBLK,BANKED
	movlw	53
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	movff	WIZ_READ,WIZ_LINKREGISTER
	return

;********************************************************************************

;Source: WIZ_Stack.h (612)
WIZ_LISTEN
;WIZ_ResetSocket WizLsSock
	movff	WIZLSSOCK,WIZRSSOCK
	rcall	WIZ_RESETSOCKET
;WIZ_Open WizLsSock, WIZ_MODE_TCP, WizLsPort
	movff	WIZLSSOCK,WIZOPSOCK
	movlw	1
	banksel	WIZOPMODE
	movwf	WIZOPMODE,BANKED
	movff	WIZLSPORT,WIZOPPORT
	movff	WIZLSPORT_H,WIZOPPORT_H
	banksel	0
	rcall	WIZ_OPEN
;WIZ_Command WizLsSock, WIZ_CMD_LISTEN
	movff	WIZLSSOCK,WIZCMDSOCK
	movlw	2
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	bra	WIZ_COMMAND

;********************************************************************************

;Source: WIZ_Stack.h (950)
FN_WIZ_MASKGATEWAYOK
;1 = Net_Mask and Net_Gateway can be right for the address Net_IP: the mask's first byte is not 0, the gateway's
;first byte is not 0, and the gateway is on the board's own network (each byte of gateway And mask equals the
;same byte of IP And mask). Each And is worked out into a variable first, one test per If
;Dim WizMgNet, WizMgGw As Byte
;WIZ_MaskGatewayOk = 0
	banksel	WIZ_MASKGATEWAYOK
	clrf	WIZ_MASKGATEWAYOK,BANKED
;If Net_Mask1 = 0 Then Exit Function
	banksel	NET_MASK1
	movf	NET_MASK1,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF447
;If Net_Mask1 = 0 Then Exit Function
	banksel	0
	return
;If Net_Mask1 = 0 Then Exit Function
ENDIF447
;If Net_Gateway1 = 0 Then Exit Function
	movf	NET_GATEWAY1,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF448
;If Net_Gateway1 = 0 Then Exit Function
	banksel	0
	return
;If Net_Gateway1 = 0 Then Exit Function
ENDIF448
;WizMgNet = Net_IP1 And Net_Mask1 : WizMgGw = Net_Gateway1 And Net_Mask1
	movf	NET_IP1,W,BANKED
	andwf	NET_MASK1,W,BANKED
	banksel	WIZMGNET
	movwf	WIZMGNET,BANKED
;WizMgNet = Net_IP1 And Net_Mask1 : WizMgGw = Net_Gateway1 And Net_Mask1
	banksel	NET_GATEWAY1
	movf	NET_GATEWAY1,W,BANKED
	andwf	NET_MASK1,W,BANKED
	banksel	WIZMGGW
	movwf	WIZMGGW,BANKED
;If WizMgNet <> WizMgGw Then Exit Function
	subwf	WIZMGNET,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF449
;If WizMgNet <> WizMgGw Then Exit Function
	banksel	0
	return
;If WizMgNet <> WizMgGw Then Exit Function
ENDIF449
;WizMgNet = Net_IP2 And Net_Mask2 : WizMgGw = Net_Gateway2 And Net_Mask2
	banksel	NET_IP2
	movf	NET_IP2,W,BANKED
	andwf	NET_MASK2,W,BANKED
	banksel	WIZMGNET
	movwf	WIZMGNET,BANKED
;WizMgNet = Net_IP2 And Net_Mask2 : WizMgGw = Net_Gateway2 And Net_Mask2
	banksel	NET_GATEWAY2
	movf	NET_GATEWAY2,W,BANKED
	andwf	NET_MASK2,W,BANKED
	banksel	WIZMGGW
	movwf	WIZMGGW,BANKED
;If WizMgNet <> WizMgGw Then Exit Function
	subwf	WIZMGNET,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF450
;If WizMgNet <> WizMgGw Then Exit Function
	banksel	0
	return
;If WizMgNet <> WizMgGw Then Exit Function
ENDIF450
;WizMgNet = Net_IP3 And Net_Mask3 : WizMgGw = Net_Gateway3 And Net_Mask3
	banksel	NET_IP3
	movf	NET_IP3,W,BANKED
	andwf	NET_MASK3,W,BANKED
	banksel	WIZMGNET
	movwf	WIZMGNET,BANKED
;WizMgNet = Net_IP3 And Net_Mask3 : WizMgGw = Net_Gateway3 And Net_Mask3
	banksel	NET_GATEWAY3
	movf	NET_GATEWAY3,W,BANKED
	andwf	NET_MASK3,W,BANKED
	banksel	WIZMGGW
	movwf	WIZMGGW,BANKED
;If WizMgNet <> WizMgGw Then Exit Function
	subwf	WIZMGNET,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF451
;If WizMgNet <> WizMgGw Then Exit Function
	banksel	0
	return
;If WizMgNet <> WizMgGw Then Exit Function
ENDIF451
;WizMgNet = Net_IP4 And Net_Mask4 : WizMgGw = Net_Gateway4 And Net_Mask4
	banksel	NET_IP4
	movf	NET_IP4,W,BANKED
	andwf	NET_MASK4,W,BANKED
	banksel	WIZMGNET
	movwf	WIZMGNET,BANKED
;WizMgNet = Net_IP4 And Net_Mask4 : WizMgGw = Net_Gateway4 And Net_Mask4
	banksel	NET_GATEWAY4
	movf	NET_GATEWAY4,W,BANKED
	andwf	NET_MASK4,W,BANKED
	banksel	WIZMGGW
	movwf	WIZMGGW,BANKED
;If WizMgNet <> WizMgGw Then Exit Function
	subwf	WIZMGNET,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF452
;If WizMgNet <> WizMgGw Then Exit Function
	banksel	0
	return
;If WizMgNet <> WizMgGw Then Exit Function
ENDIF452
;WIZ_MaskGatewayOk = 1
	movlw	1
	banksel	WIZ_MASKGATEWAYOK
	movwf	WIZ_MASKGATEWAYOK,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (494)
WIZ_OPEN
;Close the socket, clear its interrupt bits, set mode and local port, open it (state INIT for TCP, UDP for UDP)
;WIZ_Command WizOpSock, WIZ_CMD_CLOSE
	movff	WIZOPSOCK,WIZCMDSOCK
	movlw	16
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_Write WizOpSock, WIZ_BLK_REG, WIZ_SN_IR, 0xFF
	movff	WIZOPSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	setf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Write WizOpSock, WIZ_BLK_REG, WIZ_SN_MR, WizOpMode
	movff	WIZOPSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	clrf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZOPMODE,WIZWRDATA
	banksel	0
	call	WIZ_WRITE
;WIZ_Write16 WizOpSock, WIZ_BLK_REG, WIZ_SN_PORT, WizOpPort
	movff	WIZOPSOCK,WIZW16SOCK
	movlw	1
	banksel	WIZW16BLK
	movwf	WIZW16BLK,BANKED
	movlw	4
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movff	WIZOPPORT,WIZW16DATA
	movff	WIZOPPORT_H,WIZW16DATA_H
	banksel	0
	call	WIZ_WRITE16
;WIZ_Command WizOpSock, WIZ_CMD_OPEN
	movff	WIZOPSOCK,WIZCMDSOCK
	movlw	1
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	goto	WIZ_COMMAND

;********************************************************************************

;Source: WIZ_Stack.h (601)
WIZ_OPENSERVERS
;The listening sockets: web server (two) and terminal
;WIZ_Listen WIZ_SOCK_WEB, TCP_LISTEN_PORT
	banksel	WIZLSSOCK
	clrf	WIZLSSOCK,BANKED
	movlw	80
	movwf	WIZLSPORT,BANKED
	clrf	WIZLSPORT_H,BANKED
	banksel	0
	rcall	WIZ_LISTEN
;WIZ_Listen WIZ_SOCK_WEB2, TCP_LISTEN_PORT
	movlw	3
	banksel	WIZLSSOCK
	movwf	WIZLSSOCK,BANKED
	movlw	80
	movwf	WIZLSPORT,BANKED
	clrf	WIZLSPORT_H,BANKED
	banksel	0
	bra	WIZ_LISTEN

;********************************************************************************

;Source: WIZ_Driver.h (621)
WIZ_PRINTIP
;Four bytes of a common register as a dotted address
;Dim WizPrIndex As Byte
;For WizPrIndex = 0 To 3
;Legacy method
	banksel	WIZPRINDEX
	setf	WIZPRINDEX,BANKED
SysForLoop12
	incf	WIZPRINDEX,F,BANKED
;CONSOLE_Number WIZ_Read(0, WIZ_BLK_COMMON, WizPrAddr + WizPrIndex)
	clrf	WIZRDSOCK,BANKED
	clrf	WIZRDBLK,BANKED
	movf	WIZPRINDEX,W,BANKED
	addwf	WIZPRADDR,W,BANKED
	movwf	WIZRDADDR,BANKED
	movlw	0
	addwfc	WIZPRADDR_H,W,BANKED
	movwf	WIZRDADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	movff	WIZ_READ,CONVALUE
	clrf	CONVALUE_H,ACCESS
	clrf	CONVALUE_U,ACCESS
	clrf	CONVALUE_E,ACCESS
	call	CONSOLE_NUMBER
;If WizPrIndex < 3 Then CONSOLE_Print "."
	movlw	3
	banksel	WIZPRINDEX
	subwf	WIZPRINDEX,W,BANKED
	btfsc	STATUS, C,ACCESS
	bra	ENDIF160
;If WizPrIndex < 3 Then CONSOLE_Print "."
	lfsr	1,SYSSTRINGPARAM4
	movlw	low StringTable74
	movwf	TBLPTRL,ACCESS
	movlw	high StringTable74
	movwf	TBLPTRH,ACCESS
	movlw	upper StringTable74
	movwf	TBLPTRU,ACCESS
	banksel	0
	call	SYSREADSTRING
	movlw	low SYSSTRINGPARAM4
	banksel	SYSCONTEXTHANDLER
	movwf	SysCONTEXTHandler,BANKED
	movlw	high SYSSTRINGPARAM4
	movwf	SysCONTEXTHandler_H,BANKED
;Using SYSSTRINGPARAM4*1
	banksel	0
	call	CONSOLE_PRINT
;If WizPrIndex < 3 Then CONSOLE_Print "."
ENDIF160
;Next
	movlw	3
	banksel	WIZPRINDEX
	subwf	WIZPRINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop12
SysForLoopEnd12
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (736)
WIZ_PUMP
;The next piece of the socket's stream: wait for the last SEND to finish, then TCP_FillData builds up to TCP_MSS
;bytes (as much as the TX buffer takes) at EthFrame(TCP_DATA), copied to the socket and sent. After the last piece
;of a stream with close: DISCON
;Dim WizPmIr As Byte
;Dim WizPmCount, WizPmFree, WizPmNow As Word
;If WIZ_Sending(WizPmSock) = 1 Then
	lfsr	0,WIZ_SENDING
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	decf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF90
;WizPmIr = WIZ_Read(WizPmSock, WIZ_BLK_REG, WIZ_SN_IR)
	movff	WIZPMSOCK,WIZRDSOCK
	movlw	1
	movwf	WIZRDBLK,BANKED
	movlw	2
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	movff	WIZ_READ,WIZPMIR
;If (WizPmIr And WIZ_IR_SENDOK) = 0 Then
	movlw	16
	banksel	WIZPMIR
	andwf	WIZPMIR,W,BANKED
	banksel	SYSTEMP2
	movwf	SysTemp2,BANKED
	movff	SysTemp2,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPEQUAL
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF97
;No SEND_OK within 1 s: give the stream up (the watchdog closes the socket)
;WizPmNow = Millis()
	call	FN_MILLIS
	movff	MILLIS,WIZPMNOW
	movff	MILLIS_H,WIZPMNOW_H
;If WizPmNow - WIZ_SendStart(WizPmSock) > 1000 Then
	lfsr	0,WIZ_SENDSTART
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	banksel	SYSARRAYTEMP1_H
	clrf	SysArrayTemp1_H,BANKED
	movff	POSTINC0,SysArrayTemp1_H
	movf	SysArrayTemp1,W,BANKED
	banksel	WIZPMNOW
	subwf	WIZPMNOW,W,BANKED
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movf	SysArrayTemp1_H,W,BANKED
	banksel	WIZPMNOW_H
	subwfb	WIZPMNOW_H,W,BANKED
	banksel	SYSTEMP1_H
	movwf	SysTemp1_H,BANKED
	movff	SysTemp1,SysWORDTempB
	movff	SysTemp1_H,SysWORDTempB_H
	movlw	232
	movwf	SysWORDTempA,ACCESS
	movlw	3
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF100
;WIZ_Sending(WizPmSock) = 0
	lfsr	0,WIZ_SENDING
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Streaming(WizPmSock) = 0
	lfsr	0,WIZ_STREAMING
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;End If
ENDIF100
;Exit Sub
	banksel	0
	return
;End If
ENDIF97
;WIZ_Write WizPmSock, WIZ_BLK_REG, WIZ_SN_IR, WIZ_IR_SENDOK
	movff	WIZPMSOCK,WIZWRSOCK
	movlw	1
	banksel	WIZWRBLK
	movwf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movlw	16
	movwf	WIZWRDATA,BANKED
	banksel	0
	call	WIZ_WRITE
;WIZ_Sending(WizPmSock) = 0
	lfsr	0,WIZ_SENDING
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;End If
ENDIF90
;If WIZ_Streaming(WizPmSock) = 0 Then Exit Sub
	lfsr	0,WIZ_STREAMING
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movf	INDF0,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF91
;If WIZ_Streaming(WizPmSock) = 0 Then Exit Sub
	banksel	0
	return
;If WIZ_Streaming(WizPmSock) = 0 Then Exit Sub
ENDIF91
;WizPmCount = WIZ_StreamLength(WizPmSock) - WIZ_StreamOffset(WizPmSock)
	lfsr	0,WIZ_STREAMOFFSET
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	banksel	SYSARRAYTEMP1_H
	clrf	SysArrayTemp1_H,BANKED
	movff	POSTINC0,SysArrayTemp1_H
	lfsr	0,WIZ_STREAMLENGTH
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp2
	banksel	SYSARRAYTEMP2_H
	clrf	SysArrayTemp2_H,BANKED
	movff	POSTINC0,SysArrayTemp2_H
	movf	SysArrayTemp1,W,BANKED
	subwf	SysArrayTemp2,W,BANKED
	movwf	WIZPMCOUNT,BANKED
	movf	SysArrayTemp1_H,W,BANKED
	subwfb	SysArrayTemp2_H,W,BANKED
	banksel	WIZPMCOUNT_H
	movwf	WIZPMCOUNT_H,BANKED
;If WizPmCount = 0 Then
	movff	WIZPMCOUNT,SysWORDTempA
	movff	WIZPMCOUNT_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF92
;Everything has been sent
;WIZ_Streaming(WizPmSock) = 0
	lfsr	0,WIZ_STREAMING
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;If WIZ_StreamClose(WizPmSock) = 1 Then WIZ_Command WizPmSock, WIZ_CMD_DISCON
	lfsr	0,WIZ_STREAMCLOSE
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	decf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF98
;If WIZ_StreamClose(WizPmSock) = 1 Then WIZ_Command WizPmSock, WIZ_CMD_DISCON
	movff	WIZPMSOCK,WIZCMDSOCK
	movlw	8
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;If WIZ_StreamClose(WizPmSock) = 1 Then WIZ_Command WizPmSock, WIZ_CMD_DISCON
ENDIF98
;Exit Sub
	banksel	0
	return
;End If
ENDIF92
;If WizPmCount > TCP_MSS Then WizPmCount = TCP_MSS
	movff	WIZPMCOUNT,SysWORDTempB
	movff	WIZPMCOUNT_H,SysWORDTempB_H
	movlw	24
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF93
;If WizPmCount > TCP_MSS Then WizPmCount = TCP_MSS
	movlw	24
	banksel	WIZPMCOUNT
	movwf	WIZPMCOUNT,BANKED
	movlw	2
	banksel	WIZPMCOUNT_H
	movwf	WIZPMCOUNT_H,BANKED
;If WizPmCount > TCP_MSS Then WizPmCount = TCP_MSS
ENDIF93
;WizPmFree = WIZ_TxFree(WizPmSock)
	movff	WIZPMSOCK,WIZTFSOCK
	banksel	0
	call	FN_WIZ_TXFREE
	movff	WIZ_TXFREE,WIZPMFREE
	movff	WIZ_TXFREE_H,WIZPMFREE_H
;If WizPmCount > WizPmFree Then WizPmCount = WizPmFree
	movff	WIZPMCOUNT,SysWORDTempB
	movff	WIZPMCOUNT_H,SysWORDTempB_H
	movff	WIZPMFREE,SysWORDTempA
	movff	WIZPMFREE_H,SysWORDTempA_H
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF94
;If WizPmCount > WizPmFree Then WizPmCount = WizPmFree
	movff	WIZPMFREE,WIZPMCOUNT
	movff	WIZPMFREE_H,WIZPMCOUNT_H
;If WizPmCount > WizPmFree Then WizPmCount = WizPmFree
ENDIF94
;If WizPmCount = 0 Then Exit Sub
	movff	WIZPMCOUNT,SysWORDTempA
	movff	WIZPMCOUNT_H,SysWORDTempA_H
	clrf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPEQUAL16
	btfsc	SysByteTempX,0,ACCESS
;If WizPmCount = 0 Then Exit Sub
	return
;If WizPmCount = 0 Then Exit Sub
;TCP_Conn = WIZ_ConnOf(WizPmSock)
	movff	WIZPMSOCK,WIZCOSOCK
	call	FN_WIZ_CONNOF
	movff	WIZ_CONNOF,TCP_CONN
;TCP_FillData WIZ_StreamOffset(WizPmSock), WizPmCount
	lfsr	0,WIZ_STREAMOFFSET
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	movff	POSTINC0,SysArrayTemp1_H
	movff	SysArrayTemp1,TCPFILLOFFSET
	movff	SysArrayTemp1_H,TCPFILLOFFSET_H
	movff	WIZPMCOUNT,TCPFILLCOUNT
	movff	WIZPMCOUNT_H,TCPFILLCOUNT_H
	banksel	0
	call	TCP_FILLDATA
;WIZ_TxWrite WizPmSock, TCP_DATA, WizPmCount
	movff	WIZPMSOCK,WIZTXSOCK
	movlw	54
	banksel	WIZTXFROM
	movwf	WIZTXFROM,BANKED
	clrf	WIZTXFROM_H,BANKED
	movff	WIZPMCOUNT,WIZTXCOUNT
	movff	WIZPMCOUNT_H,WIZTXCOUNT_H
	banksel	0
	call	WIZ_TXWRITE
;WIZ_Command WizPmSock, WIZ_CMD_SEND
	movff	WIZPMSOCK,WIZCMDSOCK
	movlw	32
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_Sending(WizPmSock) = 1
	lfsr	0,WIZ_SENDING
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movlw	1
	movwf	INDF0,ACCESS
;WIZ_SendStart(WizPmSock) = Millis()
	banksel	0
	call	FN_MILLIS
	movff	MILLIS,SysArrayTemp1
	movff	MILLIS_H,SysArrayTemp1_H
	lfsr	0,WIZ_SENDSTART
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;WIZ_Idle(WizPmSock) = 0
	lfsr	0,WIZ_IDLE
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_StreamOffset(WizPmSock) = WIZ_StreamOffset(WizPmSock) + WizPmCount
	lfsr	0,WIZ_STREAMOFFSET
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp2
	banksel	SYSARRAYTEMP2_H
	clrf	SysArrayTemp2_H,BANKED
	movff	POSTINC0,SysArrayTemp2_H
	movf	WIZPMCOUNT,W,BANKED
	addwf	SysArrayTemp2,W,BANKED
	movwf	SysArrayTemp1,BANKED
	banksel	WIZPMCOUNT_H
	movf	WIZPMCOUNT_H,W,BANKED
	banksel	SYSARRAYTEMP2_H
	addwfc	SysArrayTemp2_H,W,BANKED
	movwf	SysArrayTemp1_H,BANKED
	lfsr	0,WIZ_STREAMOFFSET
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
	movff	SysArrayTemp1_H,POSTINC0
;A stream without close is done when the chip has all of it, so the next can start
;If WIZ_StreamOffset(WizPmSock) = WIZ_StreamLength(WizPmSock) Then
	lfsr	0,WIZ_STREAMOFFSET
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp1
	banksel	SYSARRAYTEMP1_H
	clrf	SysArrayTemp1_H,BANKED
	movff	POSTINC0,SysArrayTemp1_H
	lfsr	0,WIZ_STREAMLENGTH
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	mullw	2
	movf	PRODL,W,ACCESS
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp2
	banksel	SYSARRAYTEMP2_H
	clrf	SysArrayTemp2_H,BANKED
	movff	POSTINC0,SysArrayTemp2_H
	movff	SysArrayTemp1,SysWORDTempA
	movff	SysArrayTemp1_H,SysWORDTempA_H
	movff	SysArrayTemp2,SysWORDTempB
	movff	SysArrayTemp2_H,SysWORDTempB_H
	banksel	0
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF96
;If WIZ_StreamClose(WizPmSock) = 0 Then WIZ_Streaming(WizPmSock) = 0
	lfsr	0,WIZ_STREAMCLOSE
	banksel	WIZPMSOCK
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movf	INDF0,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF99
;If WIZ_StreamClose(WizPmSock) = 0 Then WIZ_Streaming(WizPmSock) = 0
	lfsr	0,WIZ_STREAMING
	movf	WIZPMSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;If WIZ_StreamClose(WizPmSock) = 0 Then WIZ_Streaming(WizPmSock) = 0
ENDIF99
;End If
ENDIF96
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (266)
FN_WIZ_READ
;One byte from a register
;Dim WizRdData As Byte
;WIZ_Start WizRdSock, WizRdBlk, WizRdAddr, 0, 1
	movff	WIZRDSOCK,WIZSOCK
	movff	WIZRDBLK,WIZBLK
	movff	WIZRDADDR,WIZOFF
	movff	WIZRDADDR_H,WIZOFF_H
	banksel	WIZRW
	clrf	WIZRW,BANKED
	movlw	1
	banksel	WIZLEN
	movwf	WIZLEN,BANKED
	clrf	WIZLEN_H,BANKED
	banksel	0
	rcall	WIZ_START
;HWSPITransfer 0, WizRdData
	banksel	SPITXDATA
	clrf	SPITXDATA,BANKED
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZRDDATA
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
;WIZ_SpiCheck
	rcall	WIZ_SPICHECK
;WIZ_Read = WizRdData
	movff	WIZRDDATA,WIZ_READ
	return

;********************************************************************************

;Source: WIZ_Driver.h (318)
FN_WIZ_READ16
;A 16-bit register, high byte first
;Dim WizR16Data As Word
;Dim WizR16Byte As Byte
;WIZ_Start WizR16Sock, WizR16Blk, WizR16Addr, 0, 2
	movff	WIZR16SOCK,WIZSOCK
	movff	WIZR16BLK,WIZBLK
	movff	WIZR16ADDR,WIZOFF
	movff	WIZR16ADDR_H,WIZOFF_H
	banksel	WIZRW
	clrf	WIZRW,BANKED
	movlw	2
	banksel	WIZLEN
	movwf	WIZLEN,BANKED
	clrf	WIZLEN_H,BANKED
	banksel	0
	rcall	WIZ_START
;HWSPITransfer 0, WizR16Byte
	banksel	SPITXDATA
	clrf	SPITXDATA,BANKED
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZR16BYTE
;WizR16Data_H = WizR16Byte
	movff	WIZR16BYTE,WIZR16DATA_H
;HWSPITransfer 0, WizR16Byte
	banksel	SPITXDATA
	clrf	SPITXDATA,BANKED
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZR16BYTE
;[byte]WizR16Data = WizR16Byte
	movff	WIZR16BYTE,WIZR16DATA
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
;WIZ_Read16 = WizR16Data
	movff	WIZR16DATA,WIZ_READ16
	movff	WIZR16DATA_H,WIZ_READ16_H
	return

;********************************************************************************

;Source: WIZ_Stack.h (618)
WIZ_RESETSOCKET
;Forget the socket's stream and request
;WIZ_Streaming(WizRsSock) = 0
	lfsr	0,WIZ_STREAMING
	banksel	WIZRSSOCK
	movf	WIZRSSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Sending(WizRsSock) = 0
	lfsr	0,WIZ_SENDING
	movf	WIZRSSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Handled(WizRsSock) = 0
	lfsr	0,WIZ_HANDLED
	movf	WIZRSSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_Idle(WizRsSock) = 0
	lfsr	0,WIZ_IDLE
	movf	WIZRSSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (547)
WIZ_RXDISCARD
;Drop WizRdCount received bytes: move Sn_RX_RD on and give RECV
;Dim WizRdPtr As Word
;WizRdPtr = WIZ_Read16(WizRdSock, WIZ_BLK_REG, WIZ_SN_RX_RD)
	movff	WIZRDSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	40
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZRDPTR
	movff	WIZ_READ16_H,WIZRDPTR_H
;WIZ_Write16 WizRdSock, WIZ_BLK_REG, WIZ_SN_RX_RD, WizRdPtr + WizRdCount
	movff	WIZRDSOCK,WIZW16SOCK
	movlw	1
	banksel	WIZW16BLK
	movwf	WIZW16BLK,BANKED
	movlw	40
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movf	WIZRDCOUNT,W,BANKED
	addwf	WIZRDPTR,W,BANKED
	movwf	WIZW16DATA,BANKED
	movf	WIZRDCOUNT_H,W,BANKED
	addwfc	WIZRDPTR_H,W,BANKED
	movwf	WIZW16DATA_H,BANKED
	banksel	0
	call	WIZ_WRITE16
;WIZ_Command WizRdSock, WIZ_CMD_RECV
	movff	WIZRDSOCK,WIZCMDSOCK
	movlw	64
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	goto	WIZ_COMMAND

;********************************************************************************

;Source: WIZ_Driver.h (525)
WIZ_RXREAD
;WizRxCount received bytes into EthFrame(WizRxTo ...), then move Sn_RX_RD on and give RECV.
;The caller keeps WizRxTo + WizRxCount within ETH_BUFFER_SIZE
;Dim WizRxPtr, WizRxChunk As Word
;Dim WizRxByte As Byte
;WizRxPtr = WIZ_Read16(WizRxSock, WIZ_BLK_REG, WIZ_SN_RX_RD)
	movff	WIZRXSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	40
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZRXPTR
	movff	WIZ_READ16_H,WIZRXPTR_H
;Do While WizRxCount > 0
SysDoLoop_S8
	movff	wizrxcount,SysWORDTempB
	movff	wizrxcount_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E8
;WizRxChunk = WIZ_Burst(WizRxPtr, WizRxCount)
	movff	WIZRXPTR,WIZBUPTR
	movff	WIZRXPTR_H,WIZBUPTR_H
	movff	WIZRXCOUNT,WIZBUCOUNT
	movff	WIZRXCOUNT_H,WIZBUCOUNT_H
	call	FN_WIZ_BURST
	movff	WIZ_BURST,WIZRXCHUNK
	movff	WIZ_BURST_H,WIZRXCHUNK_H
;WIZ_Start WizRxSock, WIZ_BLK_RX, WizRxPtr, 0, WizRxChunk
	movff	WIZRXSOCK,WIZSOCK
	movlw	3
	banksel	WIZBLK
	movwf	WIZBLK,BANKED
	movff	WIZRXPTR,WIZOFF
	movff	WIZRXPTR_H,WIZOFF_H
	banksel	WIZRW
	clrf	WIZRW,BANKED
	movff	WIZRXCHUNK,WIZLEN
	movff	WIZRXCHUNK_H,WIZLEN_H
	banksel	0
	rcall	WIZ_START
;WizRxPtr = WizRxPtr + WizRxChunk
	banksel	WIZRXCHUNK
	movf	WIZRXCHUNK,W,BANKED
	addwf	WIZRXPTR,F,BANKED
	movf	WIZRXCHUNK_H,W,BANKED
	addwfc	WIZRXPTR_H,F,BANKED
;WizRxCount = WizRxCount - WizRxChunk
	movf	WIZRXCHUNK,W,BANKED
	subwf	WIZRXCOUNT,F,BANKED
	movf	WIZRXCHUNK_H,W,BANKED
	subwfb	WIZRXCOUNT_H,F,BANKED
;Repeat WizRxChunk
	movff	WIZRXCHUNK,SysRepeatTemp2
	movff	WIZRXCHUNK_H,SysRepeatTemp2_H
	movff	SYSREPEATTEMP2,SysWORDTempA
	movff	SYSREPEATTEMP2_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysRepeatLoopEnd2
	banksel	SYSREPEATTEMP2
	movf	SYSREPEATTEMP2,F,BANKED
	btfss	STATUS, Z,ACCESS
	incf	SysRepeatTemp2_H,F,BANKED
SysRepeatLoop2
;HWSPITransfer 0, WizRxByte
	banksel	SPITXDATA
	clrf	SPITXDATA,BANKED
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZRXBYTE
;EthFrame(WizRxTo) = WizRxByte
	lfsr	0,ETHFRAME
	banksel	WIZRXTO
	movf	WIZRXTO,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	WIZRXTO_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	WIZRXBYTE,INDF0
;WizRxTo++
	incf	WIZRXTO,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	WIZRXTO_H,F,BANKED
;End Repeat
	banksel	SYSREPEATTEMP2
	decfsz	SysRepeatTemp2,F,BANKED
	bra	SysRepeatLoop2
	decfsz	SysRepeatTemp2_H,F,BANKED
	bra	SysRepeatLoop2
SysRepeatLoopEnd2
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
;Loop
	bra	SysDoLoop_S8
SysDoLoop_E8
;WIZ_Write16 WizRxSock, WIZ_BLK_REG, WIZ_SN_RX_RD, WizRxPtr
	movff	WIZRXSOCK,WIZW16SOCK
	movlw	1
	banksel	WIZW16BLK
	movwf	WIZW16BLK,BANKED
	movlw	40
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movff	WIZRXPTR,WIZW16DATA
	movff	WIZRXPTR_H,WIZW16DATA_H
	banksel	0
	call	WIZ_WRITE16
;WIZ_Command WizRxSock, WIZ_CMD_RECV
	movff	WIZRXSOCK,WIZCMDSOCK
	movlw	64
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	goto	WIZ_COMMAND

;********************************************************************************

;Source: WIZ_Driver.h (503)
FN_WIZ_RXSIZE
;Bytes received; read until two readings agree (the chip may change it between the two bytes)
;Dim WizRsOld, WizRsNew As Word
;WizRsNew = WIZ_Read16(WizRsSock, WIZ_BLK_REG, WIZ_SN_RX_RSR)
	movff	WIZRSSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	38
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZRSNEW
	movff	WIZ_READ16_H,WIZRSNEW_H
;Do
SysDoLoop_S6
;WizRsOld = WizRsNew
	movff	WIZRSNEW,WIZRSOLD
	movff	WIZRSNEW_H,WIZRSOLD_H
;WizRsNew = WIZ_Read16(WizRsSock, WIZ_BLK_REG, WIZ_SN_RX_RSR)
	movff	WIZRSSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	38
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZRSNEW
	movff	WIZ_READ16_H,WIZRSNEW_H
;Loop While WizRsOld <> WizRsNew
	movff	wizrsold,SysWORDTempA
	movff	wizrsold_H,SysWORDTempA_H
	movff	wizrsnew,SysWORDTempB
	movff	wizrsnew_H,SysWORDTempB_H
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
	bra	SysDoLoop_S6
SysDoLoop_E6
;WIZ_RxSize = WizRsNew
	movff	WIZRSNEW,WIZ_RXSIZE
	movff	WIZRSNEW_H,WIZ_RXSIZE_H
	return

;********************************************************************************

;Source: WIZ_Stack.h (653)
WIZ_SERVICESOCKET
;One socket: send more of its stream, pass received data on, close what the peer closed, listen again
;Dim WizSvState, WizSvConn, WizSvIndex As Byte
;Dim WizSvSize, WizSvRead As Word
;WizSvState = WIZ_Status(WizSvSock)
	movff	WIZSVSOCK,WIZSTSOCK
	rcall	FN_WIZ_STATUS
	movff	WIZ_STATUS,WIZSVSTATE
;WizSvConn = WIZ_ConnOf(WizSvSock)
	movff	WIZSVSOCK,WIZCOSOCK
	call	FN_WIZ_CONNOF
	movff	WIZ_CONNOF,WIZSVCONN
;If WizSvState = WIZ_SOCK_CLOSED Then
	banksel	WIZSVSTATE
	movf	WIZSVSTATE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF71
;WIZ_ResetSocket WizSvSock
	movff	WIZSVSOCK,WIZRSSOCK
	banksel	0
	rcall	WIZ_RESETSOCKET
;Servers listen again; the client stays closed until TCP_Connect
;If WizSvSock <> WIZ_SOCK_CLIENT Then
	banksel	WIZSVSOCK
	decf	WIZSVSOCK,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF76
;If WizSvSock = WIZ_SOCK_TERM Then
	movlw	2
	subwf	WIZSVSOCK,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ELSE83_1
;WIZ_Listen WizSvSock, TCP_TERMINAL_PORT
	movff	WIZSVSOCK,WIZLSSOCK
	movlw	23
	banksel	WIZLSPORT
	movwf	WIZLSPORT,BANKED
	clrf	WIZLSPORT_H,BANKED
	banksel	0
	rcall	WIZ_LISTEN
;Else
	bra	ENDIF83
ELSE83_1
;WIZ_Listen WizSvSock, TCP_LISTEN_PORT
	movff	WIZSVSOCK,WIZLSSOCK
	movlw	80
	banksel	WIZLSPORT
	movwf	WIZLSPORT,BANKED
	clrf	WIZLSPORT_H,BANKED
	banksel	0
	rcall	WIZ_LISTEN
;End If
ENDIF83
;End If
ENDIF76
;Exit Sub
	banksel	0
	return
;End If
ENDIF71
;If WizSvState <> WIZ_SOCK_ESTABLISHED Then
	movlw	23
	subwf	WIZSVSTATE,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF72
;If WizSvState <> WIZ_SOCK_CLOSE_WAIT Then Exit Sub
	movlw	28
	subwf	WIZSVSTATE,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF77
;If WizSvState <> WIZ_SOCK_CLOSE_WAIT Then Exit Sub
	banksel	0
	return
;If WizSvState <> WIZ_SOCK_CLOSE_WAIT Then Exit Sub
ENDIF77
;End If
ENDIF72
;More of the stream
;WIZ_Pump WizSvSock
	movff	WIZSVSOCK,WIZPMSOCK
	banksel	0
	rcall	WIZ_PUMP
;Received data
;WizSvSize = WIZ_RxSize(WizSvSock)
	movff	WIZSVSOCK,WIZRSSOCK
	rcall	FN_WIZ_RXSIZE
	movff	WIZ_RXSIZE,WIZSVSIZE
	movff	WIZ_RXSIZE_H,WIZSVSIZE_H
;If WizSvSize > 0 Then
	movff	WIZSVSIZE,SysWORDTempB
	movff	WIZSVSIZE_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF73
;WIZ_Idle(WizSvSock) = 0
	lfsr	0,WIZ_IDLE
	banksel	WIZSVSOCK
	movf	WIZSVSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;If WizSvConn = 0 Then
	movf	WIZSVCONN,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF78
;Web server: one request at a time (the HTTP library has one reply state); later data of a request dropped
;If WIZ_Handled(WizSvSock) = 1 Then
	lfsr	0,WIZ_HANDLED
	movf	WIZSVSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	decf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ELSE84_1
;WIZ_RxDiscard WizSvSock, WizSvSize
	movff	WIZSVSOCK,WIZRDSOCK
	movff	WIZSVSIZE,WIZRDCOUNT
	movff	WIZSVSIZE_H,WIZRDCOUNT_H
	banksel	0
	rcall	WIZ_RXDISCARD
;WizSvSize = 0
	banksel	WIZSVSIZE
	clrf	WIZSVSIZE,BANKED
	clrf	WIZSVSIZE_H,BANKED
;Else
	bra	ENDIF84
ELSE84_1
;If WIZ_Streaming(WIZ_SOCK_WEB) = 1 Then WizSvSize = 0
	banksel	SYSWIZ_STREAMING_0
	decf	SYSWIZ_STREAMING_0,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF87
;If WIZ_Streaming(WIZ_SOCK_WEB) = 1 Then WizSvSize = 0
	banksel	WIZSVSIZE
	clrf	WIZSVSIZE,BANKED
	clrf	WIZSVSIZE_H,BANKED
;If WIZ_Streaming(WIZ_SOCK_WEB) = 1 Then WizSvSize = 0
ENDIF87
;If WIZ_Streaming(WIZ_SOCK_WEB2) = 1 Then WizSvSize = 0
	banksel	SYSWIZ_STREAMING_3
	decf	SYSWIZ_STREAMING_3,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF88
;If WIZ_Streaming(WIZ_SOCK_WEB2) = 1 Then WizSvSize = 0
	banksel	WIZSVSIZE
	clrf	WIZSVSIZE,BANKED
	clrf	WIZSVSIZE_H,BANKED
;If WIZ_Streaming(WIZ_SOCK_WEB2) = 1 Then WizSvSize = 0
ENDIF88
;End If
ENDIF84
;End If
ENDIF78
;End If
ENDIF73
;If WizSvSize > 0 Then
	movff	WIZSVSIZE,SysWORDTempB
	movff	WIZSVSIZE_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF74
;WizSvRead = WizSvSize
	movff	WIZSVSIZE,WIZSVREAD
	movff	WIZSVSIZE_H,WIZSVREAD_H
;If WizSvRead > ETH_BUFFER_SIZE - TCP_DATA Then WizSvRead = ETH_BUFFER_SIZE - TCP_DATA
	movff	WIZSVREAD,SysWORDTempB
	movff	WIZSVREAD_H,SysWORDTempB_H
	movlw	34
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF79
;If WizSvRead > ETH_BUFFER_SIZE - TCP_DATA Then WizSvRead = ETH_BUFFER_SIZE - TCP_DATA
	movlw	34
	banksel	WIZSVREAD
	movwf	WIZSVREAD,BANKED
	movlw	2
	movwf	WIZSVREAD_H,BANKED
;If WizSvRead > ETH_BUFFER_SIZE - TCP_DATA Then WizSvRead = ETH_BUFFER_SIZE - TCP_DATA
ENDIF79
;WIZ_RxRead WizSvSock, TCP_DATA, WizSvRead
	movff	WIZSVSOCK,WIZRXSOCK
	movlw	54
	banksel	WIZRXTO
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movff	WIZSVREAD,WIZRXCOUNT
	movff	WIZSVREAD_H,WIZRXCOUNT_H
	banksel	0
	rcall	WIZ_RXREAD
;If WizSvConn = 0 Then
	banksel	WIZSVCONN
	movf	WIZSVCONN,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF80
;If WizSvSize > WizSvRead Then WIZ_RxDiscard WizSvSock, WizSvSize - WizSvRead
	movff	WIZSVSIZE,SysWORDTempB
	movff	WIZSVSIZE_H,SysWORDTempB_H
	movff	WIZSVREAD,SysWORDTempA
	movff	WIZSVREAD_H,SysWORDTempA_H
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF85
;If WizSvSize > WizSvRead Then WIZ_RxDiscard WizSvSock, WizSvSize - WizSvRead
	movff	WIZSVSOCK,WIZRDSOCK
	banksel	WIZSVREAD
	movf	WIZSVREAD,W,BANKED
	subwf	WIZSVSIZE,W,BANKED
	movwf	WIZRDCOUNT,BANKED
	movf	WIZSVREAD_H,W,BANKED
	subwfb	WIZSVSIZE_H,W,BANKED
	movwf	WIZRDCOUNT_H,BANKED
	banksel	0
	rcall	WIZ_RXDISCARD
;If WizSvSize > WizSvRead Then WIZ_RxDiscard WizSvSock, WizSvSize - WizSvRead
ENDIF85
;WIZ_Handled(WizSvSock) = 1
	lfsr	0,WIZ_HANDLED
	banksel	WIZSVSOCK
	movf	WIZSVSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movlw	1
	movwf	INDF0,ACCESS
;End If
ENDIF80
;The peer's address where the IPv4 header has it
;For WizSvIndex = 0 To 3
;Legacy method
	setf	WIZSVINDEX,BANKED
SysForLoop4
	incf	WIZSVINDEX,F,BANKED
;EthFrame(IP_SRC + WizSvIndex) = WIZ_Read(WizSvSock, WIZ_BLK_REG, WIZ_SN_DIPR + WizSvIndex)
	movff	WIZSVSOCK,WIZRDSOCK
	movlw	1
	movwf	WIZRDBLK,BANKED
	movlw	12
	addwf	WIZSVINDEX,W,BANKED
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	btfsc	STATUS,C,ACCESS
	incf	WIZRDADDR_H,F,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	lfsr	0,ETHFRAME
	movlw	26
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	banksel	WIZSVINDEX
	movf	WIZSVINDEX,W,BANKED
	banksel	SYSTEMP1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	WIZ_READ,INDF0
;Next
	movlw	3
	banksel	WIZSVINDEX
	subwf	WIZSVINDEX,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop4
SysForLoopEnd4
;TCP_Conn = WizSvConn
	movff	WIZSVCONN,TCP_CONN
;TCP_RxData = TCP_DATA
	movlw	54
	banksel	TCP_RXDATA
	movwf	TCP_RXDATA,BANKED
	clrf	TCP_RXDATA_H,BANKED
;TCP_RxLength = WizSvRead
	movff	WIZSVREAD,TCP_RXLENGTH
	movff	WIZSVREAD_H,TCP_RXLENGTH_H
;WIZ_CurSock = WizSvSock
	movff	WIZSVSOCK,WIZ_CURSOCK
;TCP_HandleData
	banksel	0
	call	TCP_HANDLEDATA
;WIZ_Pump WizSvSock
	movff	WIZSVSOCK,WIZPMSOCK
	rcall	WIZ_PUMP
;End If
ENDIF74
;The peer has closed and everything is sent: close our side
;If WizSvState = WIZ_SOCK_CLOSE_WAIT Then
	movlw	28
	banksel	WIZSVSTATE
	subwf	WIZSVSTATE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF75
;If WIZ_Streaming(WizSvSock) = 0 Then
	lfsr	0,WIZ_STREAMING
	movf	WIZSVSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movf	INDF0,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF82
;If WIZ_Sending(WizSvSock) = 0 Then WIZ_Command WizSvSock, WIZ_CMD_DISCON
	lfsr	0,WIZ_SENDING
	movf	WIZSVSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movf	INDF0,F,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF86
;If WIZ_Sending(WizSvSock) = 0 Then WIZ_Command WizSvSock, WIZ_CMD_DISCON
	movff	WIZSVSOCK,WIZCMDSOCK
	movlw	8
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;If WIZ_Sending(WizSvSock) = 0 Then WIZ_Command WizSvSock, WIZ_CMD_DISCON
ENDIF86
;End If
ENDIF82
;End If
ENDIF75
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (422)
WIZ_SETGATEWAY
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_GAR, WizGw1
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	1
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZGW1,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_GAR + 1, WizGw2
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	2
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZGW2,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_GAR + 2, WizGw3
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	3
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZGW3,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_GAR + 3, WizGw4
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	4
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZGW4,WIZWRDATA
	banksel	0
	bra	WIZ_WRITE

;********************************************************************************

;Source: WIZ_Driver.h (408)
WIZ_SETIP
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SIPR, WizIP1
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	15
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZIP1,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SIPR + 1, WizIP2
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	16
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZIP2,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SIPR + 2, WizIP3
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	17
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZIP3,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SIPR + 3, WizIP4
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	18
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZIP4,WIZWRDATA
	banksel	0
	bra	WIZ_WRITE

;********************************************************************************

;Source: WIZ_Driver.h (415)
WIZ_SETMASK
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SUBR, WizMask1
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	5
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZMASK1,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SUBR + 1, WizMask2
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	6
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZMASK2,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SUBR + 2, WizMask3
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	7
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZMASK3,WIZWRDATA
	banksel	0
	rcall	WIZ_WRITE
;WIZ_Write 0, WIZ_BLK_COMMON, WIZ_SUBR + 3, WizMask4
	banksel	WIZWRSOCK
	clrf	WIZWRSOCK,BANKED
	clrf	WIZWRBLK,BANKED
	movlw	8
	movwf	WIZWRADDR,BANKED
	clrf	WIZWRADDR_H,BANKED
	movff	WIZMASK4,WIZWRDATA
	banksel	0
	bra	WIZ_WRITE

;********************************************************************************

;Source: WIZ_Stack.h (547)
WIZ_SETUPAGAIN
;After a chip reset: WIZ_Init (hardware reset, version check, MAC and the fixed address), then the address in
;use (a DHCP lease can differ from the fixed one). Every socket the chip had is gone: the web and terminal
;servers are forgotten here and opened again on link up; MQTT finds its connection closed and connects again;
;the UDP sockets are opened again when next used (UDP_Send, the echo and bridge services)
;Dim WizSuSock As Byte
;If WIZ_Init = 1 Then
	call	FN_WIZ_INIT
	banksel	WIZ_INIT
	decf	WIZ_INIT,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF62
;WIZ_SetMask Net_Mask1, Net_Mask2, Net_Mask3, Net_Mask4
	movff	NET_MASK1,WIZMASK1
	movff	NET_MASK2,WIZMASK2
	movff	NET_MASK3,WIZMASK3
	movff	NET_MASK4,WIZMASK4
	banksel	0
	rcall	WIZ_SETMASK
;WIZ_SetGateway Net_Gateway1, Net_Gateway2, Net_Gateway3, Net_Gateway4
	movff	NET_GATEWAY1,WIZGW1
	movff	NET_GATEWAY2,WIZGW2
	movff	NET_GATEWAY3,WIZGW3
	movff	NET_GATEWAY4,WIZGW4
	rcall	WIZ_SETGATEWAY
;WIZ_SetIP Net_IP1, Net_IP2, Net_IP3, Net_IP4
	movff	NET_IP1,WIZIP1
	movff	NET_IP2,WIZIP2
	movff	NET_IP3,WIZIP3
	movff	NET_IP4,WIZIP4
	rcall	WIZ_SETIP
;End If
ENDIF62
;For WizSuSock = 0 To 3
;Legacy method
	banksel	WIZSUSOCK
	setf	WIZSUSOCK,BANKED
SysForLoop3
	incf	WIZSUSOCK,F,BANKED
;WIZ_ResetSocket WizSuSock
	movff	WIZSUSOCK,WIZRSSOCK
	banksel	0
	rcall	WIZ_RESETSOCKET
;Next
	movlw	3
	banksel	WIZSUSOCK
	subwf	WIZSUSOCK,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop3
SysForLoopEnd3
;The link counts as down until three readings say up: then Stack_Tick reopens the servers
;ENC_LinkUp = 0
	banksel	ENC_LINKUP
	clrf	ENC_LINKUP,BANKED
;WIZ_LinkCount = 0
	banksel	WIZ_LINKCOUNT
	clrf	WIZ_LINKCOUNT,BANKED
;Stack_EncResetReport = 1
	movlw	1
	banksel	STACK_ENCRESETREPORT
	movwf	STACK_ENCRESETREPORT,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Stack.h (538)
FN_WIZ_SETUPINTACT
;1 = the chip still holds our set-up: the MAC address (WIZ_CheckAlive) and the IP address in use, both cleared
;to 0 by a chip reset. The IP address is compared with Net_IP4, which every address change writes (NET_SetIP)
;WIZ_SetupIntact = 0
	banksel	WIZ_SETUPINTACT
	clrf	WIZ_SETUPINTACT,BANKED
;If WIZ_CheckAlive = 0 Then Exit Function
	banksel	0
	call	FN_WIZ_CHECKALIVE
	banksel	WIZ_CHECKALIVE
	movf	WIZ_CHECKALIVE,F,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF60
;If WIZ_CheckAlive = 0 Then Exit Function
	banksel	0
	return
;If WIZ_CheckAlive = 0 Then Exit Function
ENDIF60
;If WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SIPR + 3) <> Net_IP4 Then Exit Function
	clrf	WIZRDSOCK,BANKED
	clrf	WIZRDBLK,BANKED
	movlw	18
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	banksel	NET_IP4
	movf	NET_IP4,W,BANKED
	banksel	WIZ_READ
	subwf	WIZ_READ,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF61
;If WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SIPR + 3) <> Net_IP4 Then Exit Function
	banksel	0
	return
;If WIZ_Read(0, WIZ_BLK_COMMON, WIZ_SIPR + 3) <> Net_IP4 Then Exit Function
ENDIF61
;WIZ_SetupIntact = 1
	movlw	1
	movwf	WIZ_SETUPINTACT,BANKED
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (276)
WIZ_SPICHECK
;The SPI module's error flags after a transfer: each one found is added to WIZ_SpiFlags, counted once per call in
;WIZ_SpiErrors, then cleared (software clears them). Only chips with the SPI1 module (SPI1STATUS) have them
;Dim WizSpiSeen As Byte
;WizSpiSeen = 0
	banksel	WIZSPISEEN
	clrf	WIZSPISEEN,BANKED
;If SPI1STATUS.RXRE = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_RXRE
	banksel	SPI1STATUS
	btfss	SPI1STATUS,RXRE,BANKED
	bra	ENDIF139
;If SPI1STATUS.RXRE = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_RXRE
	movlw	1
	banksel	WIZSPISEEN
	iorwf	WIZSPISEEN,F,BANKED
;If SPI1STATUS.RXRE = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_RXRE
ENDIF139
;If SPI1STATUS.TXWE = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_TXWE
	banksel	SPI1STATUS
	btfss	SPI1STATUS,TXWE,BANKED
	bra	ENDIF140
;If SPI1STATUS.TXWE = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_TXWE
	movlw	2
	banksel	WIZSPISEEN
	iorwf	WIZSPISEEN,F,BANKED
;If SPI1STATUS.TXWE = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_TXWE
ENDIF140
;If SPI1INTF.RXOIF = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_RXOIF
	banksel	SPI1INTF
	btfss	SPI1INTF,RXOIF,BANKED
	bra	ENDIF141
;If SPI1INTF.RXOIF = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_RXOIF
	movlw	4
	banksel	WIZSPISEEN
	iorwf	WIZSPISEEN,F,BANKED
;If SPI1INTF.RXOIF = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_RXOIF
ENDIF141
;If SPI1INTF.TXUIF = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_TXUIF
	banksel	SPI1INTF
	btfss	SPI1INTF,TXUIF,BANKED
	bra	ENDIF142
;If SPI1INTF.TXUIF = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_TXUIF
	movlw	8
	banksel	WIZSPISEEN
	iorwf	WIZSPISEEN,F,BANKED
;If SPI1INTF.TXUIF = 1 Then WizSpiSeen = WizSpiSeen Or WIZ_SPIF_TXUIF
ENDIF142
;If WizSpiSeen <> 0 Then
	banksel	WIZSPISEEN
	movf	WIZSPISEEN,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF143
;WIZ_SpiFlags = WIZ_SpiFlags Or WizSpiSeen
	movf	WIZ_SPIFLAGS,W,BANKED
	iorwf	WIZSPISEEN,W,BANKED
	movwf	WIZ_SPIFLAGS,BANKED
;WIZ_SpiErrors++
	incf	WIZ_SPIERRORS,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	WIZ_SPIERRORS_H,F,BANKED
;SPI1STATUS.RXRE = 0
	banksel	SPI1STATUS
	bcf	SPI1STATUS,RXRE,BANKED
;SPI1STATUS.TXWE = 0
	bcf	SPI1STATUS,TXWE,BANKED
;SPI1INTF.RXOIF = 0
	bcf	SPI1INTF,RXOIF,BANKED
;SPI1INTF.TXUIF = 0
	bcf	SPI1INTF,TXUIF,BANKED
;End If
ENDIF143
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (297)
WIZ_SPICLEAR
;RAM is not cleared at reset: the counts start at 0, and flags left from before are cleared
;WIZ_SpiFlags = 0
	banksel	WIZ_SPIFLAGS
	clrf	WIZ_SPIFLAGS,BANKED
;WIZ_SpiErrors = 0
	clrf	WIZ_SPIERRORS,BANKED
	clrf	WIZ_SPIERRORS_H,BANKED
;SPI1STATUS.RXRE = 0
	banksel	SPI1STATUS
	bcf	SPI1STATUS,RXRE,BANKED
;SPI1STATUS.TXWE = 0
	bcf	SPI1STATUS,TXWE,BANKED
;SPI1INTF.RXOIF = 0
	bcf	SPI1INTF,RXOIF,BANKED
;SPI1INTF.TXUIF = 0
	bcf	SPI1INTF,TXUIF,BANKED
	return

;********************************************************************************

;Source: WIZ_Driver.h (180)
WIZ_START
;Select the chip and send the frame header: socket WizSock, block WizBlk, address WizOff, WizRw 1 = write,
;WizLen bytes follow (the W5200 needs the length; the W5500 runs until CS goes high). The caller sends the data
;and ends with WIZ_CS = 1. The parameters are handed on: a routine that only reads another routine's parameter
;sees it as a Byte (a Word lost its high byte - 05/11/2026)
;WIZ5200_Header WizSock, WizBlk, WizOff, WizRw, WizLen
	movff	WIZSOCK,WIZ2SOCK
	movff	WIZBLK,WIZ2BLK
	movff	WIZOFF,WIZ2OFF
	movff	WIZOFF_H,WIZ2OFF_H
	movff	WIZRW,WIZ2RW
	movff	WIZLEN,WIZ2LEN
	movff	WIZLEN_H,WIZ2LEN_H
	goto	WIZ5200_HEADER

;********************************************************************************

;Source: WIZ_Driver.h (490)
FN_WIZ_STATUS
;WIZ_Status = WIZ_Read(WizStSock, WIZ_BLK_REG, WIZ_SN_SR)
	movff	WIZSTSOCK,WIZRDSOCK
	movlw	1
	banksel	WIZRDBLK
	movwf	WIZRDBLK,BANKED
	movlw	3
	movwf	WIZRDADDR,BANKED
	clrf	WIZRDADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ
	movff	WIZ_READ,WIZ_STATUS
	return

;********************************************************************************

;Source: WIZ_Stack.h (861)
FN_WIZ_TCPSTATE
;The chip's socket state as an ENC28J60_TCP.h state
;Dim WizTsRaw As Byte
;WizTsRaw = WIZ_Status(WizTsSock)
	movff	WIZTSSOCK,WIZSTSOCK
	rcall	FN_WIZ_STATUS
	movff	WIZ_STATUS,WIZTSRAW
;WIZ_TcpState = TCP_FIN_WAIT_1
	movlw	3
	banksel	WIZ_TCPSTATE
	movwf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = WIZ_SOCK_CLOSED Then WIZ_TcpState = TCP_LISTEN
	movf	WIZTSRAW,F,BANKED
	btfsc	STATUS, Z,ACCESS
;If WizTsRaw = WIZ_SOCK_CLOSED Then WIZ_TcpState = TCP_LISTEN
	clrf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = WIZ_SOCK_CLOSED Then WIZ_TcpState = TCP_LISTEN
;If WizTsRaw = WIZ_SOCK_INIT Then WIZ_TcpState = TCP_LISTEN
	movlw	19
	subwf	WIZTSRAW,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If WizTsRaw = WIZ_SOCK_INIT Then WIZ_TcpState = TCP_LISTEN
	clrf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = WIZ_SOCK_INIT Then WIZ_TcpState = TCP_LISTEN
;If WizTsRaw = WIZ_SOCK_LISTEN Then WIZ_TcpState = TCP_LISTEN
	movlw	20
	subwf	WIZTSRAW,W,BANKED
	btfsc	STATUS, Z,ACCESS
;If WizTsRaw = WIZ_SOCK_LISTEN Then WIZ_TcpState = TCP_LISTEN
	clrf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = WIZ_SOCK_LISTEN Then WIZ_TcpState = TCP_LISTEN
;If WizTsRaw = 0x15 Then WIZ_TcpState = TCP_SYN_SENT
	movlw	21
	subwf	WIZTSRAW,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF441
;If WizTsRaw = 0x15 Then WIZ_TcpState = TCP_SYN_SENT
	movlw	8
	movwf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = 0x15 Then WIZ_TcpState = TCP_SYN_SENT
ENDIF441
;If WizTsRaw = 0x16 Then WIZ_TcpState = TCP_SYN_RCVD
	movlw	22
	subwf	WIZTSRAW,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF442
;If WizTsRaw = 0x16 Then WIZ_TcpState = TCP_SYN_RCVD
	movlw	1
	movwf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = 0x16 Then WIZ_TcpState = TCP_SYN_RCVD
ENDIF442
;If WizTsRaw = WIZ_SOCK_ESTABLISHED Then WIZ_TcpState = TCP_ESTABLISHED
	movlw	23
	subwf	WIZTSRAW,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF443
;If WizTsRaw = WIZ_SOCK_ESTABLISHED Then WIZ_TcpState = TCP_ESTABLISHED
	movlw	2
	movwf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = WIZ_SOCK_ESTABLISHED Then WIZ_TcpState = TCP_ESTABLISHED
ENDIF443
;If WizTsRaw = WIZ_SOCK_CLOSE_WAIT Then WIZ_TcpState = TCP_CLOSE_WAIT
	movlw	28
	subwf	WIZTSRAW,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF444
;If WizTsRaw = WIZ_SOCK_CLOSE_WAIT Then WIZ_TcpState = TCP_CLOSE_WAIT
	movlw	7
	movwf	WIZ_TCPSTATE,BANKED
;If WizTsRaw = WIZ_SOCK_CLOSE_WAIT Then WIZ_TcpState = TCP_CLOSE_WAIT
ENDIF444
	banksel	0
	return

;********************************************************************************

;Source: WIZ_Driver.h (514)
FN_WIZ_TXFREE
;Room in the TX buffer; read until two readings agree
;Dim WizTfOld, WizTfNew As Word
;WizTfNew = WIZ_Read16(WizTfSock, WIZ_BLK_REG, WIZ_SN_TX_FSR)
	movff	WIZTFSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	32
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZTFNEW
	movff	WIZ_READ16_H,WIZTFNEW_H
;Do
SysDoLoop_S7
;WizTfOld = WizTfNew
	movff	WIZTFNEW,WIZTFOLD
	movff	WIZTFNEW_H,WIZTFOLD_H
;WizTfNew = WIZ_Read16(WizTfSock, WIZ_BLK_REG, WIZ_SN_TX_FSR)
	movff	WIZTFSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	32
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZTFNEW
	movff	WIZ_READ16_H,WIZTFNEW_H
;Loop While WizTfOld <> WizTfNew
	movff	wiztfold,SysWORDTempA
	movff	wiztfold_H,SysWORDTempA_H
	movff	wiztfnew,SysWORDTempB
	movff	wiztfnew_H,SysWORDTempB_H
	call	SYSCOMPEQUAL16
	comf	SysByteTempX,F,ACCESS
	btfsc	SysByteTempX,0,ACCESS
	bra	SysDoLoop_S7
SysDoLoop_E7
;WIZ_TxFree = WizTfNew
	movff	WIZTFNEW,WIZ_TXFREE
	movff	WIZTFNEW_H,WIZ_TXFREE_H
	return

;********************************************************************************

;Source: WIZ_Driver.h (555)
WIZ_TXWRITE
;WizTxCount bytes from EthFrame(WizTxFrom ...) into the TX buffer at Sn_TX_WR, then move Sn_TX_WR on.
;The caller checks WIZ_TxFree first and gives SEND afterwards
;Dim WizTxPtr, WizTxChunk As Word
;Dim WizTxJunk As Byte
;WizTxPtr = WIZ_Read16(WizTxSock, WIZ_BLK_REG, WIZ_SN_TX_WR)
	movff	WIZTXSOCK,WIZR16SOCK
	movlw	1
	banksel	WIZR16BLK
	movwf	WIZR16BLK,BANKED
	movlw	36
	movwf	WIZR16ADDR,BANKED
	clrf	WIZR16ADDR_H,BANKED
	banksel	0
	rcall	FN_WIZ_READ16
	movff	WIZ_READ16,WIZTXPTR
	movff	WIZ_READ16_H,WIZTXPTR_H
;Do While WizTxCount > 0
SysDoLoop_S9
	movff	wiztxcount,SysWORDTempB
	movff	wiztxcount_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	SysDoLoop_E9
;WizTxChunk = WIZ_Burst(WizTxPtr, WizTxCount)
	movff	WIZTXPTR,WIZBUPTR
	movff	WIZTXPTR_H,WIZBUPTR_H
	movff	WIZTXCOUNT,WIZBUCOUNT
	movff	WIZTXCOUNT_H,WIZBUCOUNT_H
	call	FN_WIZ_BURST
	movff	WIZ_BURST,WIZTXCHUNK
	movff	WIZ_BURST_H,WIZTXCHUNK_H
;WIZ_Start WizTxSock, WIZ_BLK_TX, WizTxPtr, 1, WizTxChunk
	movff	WIZTXSOCK,WIZSOCK
	movlw	2
	banksel	WIZBLK
	movwf	WIZBLK,BANKED
	movff	WIZTXPTR,WIZOFF
	movff	WIZTXPTR_H,WIZOFF_H
	movlw	1
	banksel	WIZRW
	movwf	WIZRW,BANKED
	movff	WIZTXCHUNK,WIZLEN
	movff	WIZTXCHUNK_H,WIZLEN_H
	banksel	0
	rcall	WIZ_START
;WizTxPtr = WizTxPtr + WizTxChunk
	banksel	WIZTXCHUNK
	movf	WIZTXCHUNK,W,BANKED
	addwf	WIZTXPTR,F,BANKED
	movf	WIZTXCHUNK_H,W,BANKED
	addwfc	WIZTXPTR_H,F,BANKED
;WizTxCount = WizTxCount - WizTxChunk
	movf	WIZTXCHUNK,W,BANKED
	subwf	WIZTXCOUNT,F,BANKED
	movf	WIZTXCHUNK_H,W,BANKED
	subwfb	WIZTXCOUNT_H,F,BANKED
;Repeat WizTxChunk
	movff	WIZTXCHUNK,SysRepeatTemp3
	movff	WIZTXCHUNK_H,SysRepeatTemp3_H
	movff	SYSREPEATTEMP3,SysWORDTempA
	movff	SYSREPEATTEMP3_H,SysWORDTempA_H
	movlw	1
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
	bra	SysRepeatLoopEnd3
	banksel	SYSREPEATTEMP3
	movf	SYSREPEATTEMP3,F,BANKED
	btfss	STATUS, Z,ACCESS
	incf	SysRepeatTemp3_H,F,BANKED
SysRepeatLoop3
;HWSPITransfer EthFrame(WizTxFrom), WizTxJunk
	lfsr	0,ETHFRAME
	banksel	WIZTXFROM
	movf	WIZTXFROM,W,BANKED
	addwf	AFSR0,F,ACCESS
	movf	WIZTXFROM_H,W,BANKED
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,SPITXDATA
	banksel	0
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZTXJUNK
;WizTxFrom++
	banksel	WIZTXFROM
	incf	WIZTXFROM,F,BANKED
	btfsc	STATUS,Z,ACCESS
	incf	WIZTXFROM_H,F,BANKED
;End Repeat
	banksel	SYSREPEATTEMP3
	decfsz	SysRepeatTemp3,F,BANKED
	bra	SysRepeatLoop3
	decfsz	SysRepeatTemp3_H,F,BANKED
	bra	SysRepeatLoop3
SysRepeatLoopEnd3
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
;Loop
	bra	SysDoLoop_S9
SysDoLoop_E9
;WIZ_Write16 WizTxSock, WIZ_BLK_REG, WIZ_SN_TX_WR, WizTxPtr
	movff	WIZTXSOCK,WIZW16SOCK
	movlw	1
	banksel	WIZW16BLK
	movwf	WIZW16BLK,BANKED
	movlw	36
	movwf	WIZW16ADDR,BANKED
	clrf	WIZW16ADDR_H,BANKED
	movff	WIZTXPTR,WIZW16DATA
	movff	WIZTXPTR_H,WIZW16DATA_H
	banksel	0
	bra	WIZ_WRITE16

;********************************************************************************

;Source: WIZ_Stack.h (1082)
WIZ_UDPSERVICE
;A datagram on UDP socket WizUsSock (local port WizUsPort): the chip gives an 8-byte header (peer address, peer
;port, data length) before the data. Laid out as the libraries expect: peer address at IP_SRC, ports at
;UDP_SRCPORT / UDP_DSTPORT, data from UDP_DATA (cut at the end of EthFrame), then UDP_HandleDatagram
;Dim WizUsSize, WizUsLength, WizUsRead As Word
;If WIZ_Status(WizUsSock) <> WIZ_SOCK_UDP Then Exit Sub
	movff	WIZUSSOCK,WIZSTSOCK
	rcall	FN_WIZ_STATUS
	movlw	34
	banksel	WIZ_STATUS
	subwf	WIZ_STATUS,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF105
;If WIZ_Status(WizUsSock) <> WIZ_SOCK_UDP Then Exit Sub
	banksel	0
	return
;If WIZ_Status(WizUsSock) <> WIZ_SOCK_UDP Then Exit Sub
ENDIF105
;WizUsSize = WIZ_RxSize(WizUsSock)
	movff	WIZUSSOCK,WIZRSSOCK
	banksel	0
	rcall	FN_WIZ_RXSIZE
	movff	WIZ_RXSIZE,WIZUSSIZE
	movff	WIZ_RXSIZE_H,WIZUSSIZE_H
;If WizUsSize < 8 Then Exit Sub
	movff	WIZUSSIZE,SysWORDTempA
	movff	WIZUSSIZE_H,SysWORDTempA_H
	movlw	8
	movwf	SysWORDTempB,ACCESS
	clrf	SysWORDTempB_H,ACCESS
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0,ACCESS
;If WizUsSize < 8 Then Exit Sub
	return
;If WizUsSize < 8 Then Exit Sub
;WIZ_RxRead WizUsSock, IP_SRC, 4
	movff	WIZUSSOCK,WIZRXSOCK
	movlw	26
	banksel	WIZRXTO
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	4
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	rcall	WIZ_RXREAD
;WIZ_RxRead WizUsSock, UDP_SRCPORT, 2
	movff	WIZUSSOCK,WIZRXSOCK
	movlw	34
	banksel	WIZRXTO
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	2
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;WIZ_RxRead WizUsSock, UDP_LENGTH, 2
	movff	WIZUSSOCK,WIZRXSOCK
	movlw	38
	banksel	WIZRXTO
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movlw	2
	movwf	WIZRXCOUNT,BANKED
	clrf	WIZRXCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXREAD
;WizUsLength_H = EthFrame(UDP_LENGTH) : [byte]WizUsLength = EthFrame(UDP_LENGTH + 1)
	movffl	SYSETHFRAME_38,WIZUSLENGTH_H
;WizUsLength_H = EthFrame(UDP_LENGTH) : [byte]WizUsLength = EthFrame(UDP_LENGTH + 1)
	lfsr	0,ETHFRAME
	movlw	38
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,WIZUSLENGTH
;WizUsRead = WizUsLength
	movff	WIZUSLENGTH,WIZUSREAD
	movff	WIZUSLENGTH_H,WIZUSREAD_H
;If WizUsRead > ETH_BUFFER_SIZE - UDP_DATA Then WizUsRead = ETH_BUFFER_SIZE - UDP_DATA
	movff	WIZUSREAD,SysWORDTempB
	movff	WIZUSREAD_H,SysWORDTempB_H
	movlw	46
	movwf	SysWORDTempA,ACCESS
	movlw	2
	movwf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF107
;If WizUsRead > ETH_BUFFER_SIZE - UDP_DATA Then WizUsRead = ETH_BUFFER_SIZE - UDP_DATA
	movlw	46
	banksel	WIZUSREAD
	movwf	WIZUSREAD,BANKED
	movlw	2
	movwf	WIZUSREAD_H,BANKED
;If WizUsRead > ETH_BUFFER_SIZE - UDP_DATA Then WizUsRead = ETH_BUFFER_SIZE - UDP_DATA
ENDIF107
;If WizUsRead > 0 Then WIZ_RxRead WizUsSock, UDP_DATA, WizUsRead
	movff	WIZUSREAD,SysWORDTempB
	movff	WIZUSREAD_H,SysWORDTempB_H
	clrf	SysWORDTempA,ACCESS
	clrf	SysWORDTempA_H,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF108
;If WizUsRead > 0 Then WIZ_RxRead WizUsSock, UDP_DATA, WizUsRead
	movff	WIZUSSOCK,WIZRXSOCK
	movlw	42
	banksel	WIZRXTO
	movwf	WIZRXTO,BANKED
	clrf	WIZRXTO_H,BANKED
	movff	WIZUSREAD,WIZRXCOUNT
	movff	WIZUSREAD_H,WIZRXCOUNT_H
	banksel	0
	call	WIZ_RXREAD
;If WizUsRead > 0 Then WIZ_RxRead WizUsSock, UDP_DATA, WizUsRead
ENDIF108
;If WizUsLength > WizUsRead Then WIZ_RxDiscard WizUsSock, WizUsLength - WizUsRead
	movff	WIZUSLENGTH,SysWORDTempB
	movff	WIZUSLENGTH_H,SysWORDTempB_H
	movff	WIZUSREAD,SysWORDTempA
	movff	WIZUSREAD_H,SysWORDTempA_H
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF109
;If WizUsLength > WizUsRead Then WIZ_RxDiscard WizUsSock, WizUsLength - WizUsRead
	movff	WIZUSSOCK,WIZRDSOCK
	banksel	WIZUSREAD
	movf	WIZUSREAD,W,BANKED
	subwf	WIZUSLENGTH,W,BANKED
	movwf	WIZRDCOUNT,BANKED
	movf	WIZUSREAD_H,W,BANKED
	subwfb	WIZUSLENGTH_H,W,BANKED
	movwf	WIZRDCOUNT_H,BANKED
	banksel	0
	call	WIZ_RXDISCARD
;If WizUsLength > WizUsRead Then WIZ_RxDiscard WizUsSock, WizUsLength - WizUsRead
ENDIF109
;EthFrame(IP_PROTO) = IP_PROTO_UDP
	movlw	17
	banksel	SYSETHFRAME_23
	movwf	SYSETHFRAME_23,BANKED
;EthFrame(UDP_DSTPORT) = WizUsPort_H : EthFrame(UDP_DSTPORT + 1) = [byte]WizUsPort
	movffl	WIZUSPORT_H,SYSETHFRAME_36
;EthFrame(UDP_DSTPORT) = WizUsPort_H : EthFrame(UDP_DSTPORT + 1) = [byte]WizUsPort
	lfsr	0,ETHFRAME
	movlw	36
	addwf	AFSR0,W,ACCESS
	banksel	SYSTEMP1
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	WIZUSPORT,INDF0
;UDP_RxSrcPort_H = EthFrame(UDP_SRCPORT) : [byte]UDP_RxSrcPort = EthFrame(UDP_SRCPORT + 1)
	movffl	SYSETHFRAME_34,UDP_RXSRCPORT_H
;UDP_RxSrcPort_H = EthFrame(UDP_SRCPORT) : [byte]UDP_RxSrcPort = EthFrame(UDP_SRCPORT + 1)
	lfsr	0,ETHFRAME
	movlw	34
	addwf	AFSR0,W,ACCESS
	movwf	SysTemp1,BANKED
	movlw	0
	addwfc	AFSR0_H,W,ACCESS
	movwf	SysTemp1_H,BANKED
	movlw	1
	addwf	SysTemp1,W,BANKED
	movwf	AFSR0,ACCESS
	movlw	0
	addwfc	SysTemp1_H,W,BANKED
	movwf	AFSR0_H,ACCESS
	movff	INDF0,UDP_RXSRCPORT
;UDP_RxDstPort = WizUsPort
	movff	WIZUSPORT,UDP_RXDSTPORT
	movff	WIZUSPORT_H,UDP_RXDSTPORT_H
;Only the bytes kept: a library reads UDP_SegLength - 8 bytes from UDP_DATA
;UDP_SegLength = WizUsRead + UDP_HEADER_LENGTH
	movlw	8
	banksel	WIZUSREAD
	addwf	WIZUSREAD,W,BANKED
	banksel	UDP_SEGLENGTH
	movwf	UDP_SEGLENGTH,BANKED
	movlw	0
	banksel	WIZUSREAD_H
	addwfc	WIZUSREAD_H,W,BANKED
	banksel	UDP_SEGLENGTH_H
	movwf	UDP_SEGLENGTH_H,BANKED
;IP_RxBroadcast = 0
	banksel	IP_RXBROADCAST
	clrf	IP_RXBROADCAST,BANKED
;UDP_HandleDatagram
	banksel	0
	goto	UDP_HANDLEDATAGRAM

;********************************************************************************

;Source: WIZ_Stack.h (569)
WIZ_WATCHDOG
;Once a second. A socket that is not listening or closed, and has made no progress (no state change, no data in,
;no piece sent) for TCP_IDLE_S seconds, gets DISCON; 5 s later CLOSE, and ENC_Service reopens a server.
;An open MQTT or terminal connection may be quiet (it has its own keep-alive): only a web connection counts
;as idle while established
;Dim WizWdState As Byte
;WizWdState = WIZ_Status(WizWdSock)
	movff	WIZWDSOCK,WIZSTSOCK
	rcall	FN_WIZ_STATUS
	movff	WIZ_STATUS,WIZWDSTATE
;If WizWdState = WIZ_SOCK_CLOSED Or WizWdState = WIZ_SOCK_LISTEN Or WizWdState = WIZ_SOCK_INIT Then
	movff	WIZWDSTATE,SysBYTETempA
	clrf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp2
	movff	WIZWDSTATE,SysBYTETempA
	movlw	20
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	movff	SysByteTempX,SysTemp1
	movff	WIZWDSTATE,SysBYTETempA
	movlw	19
	movwf	SysBYTETempB,ACCESS
	call	SYSCOMPEQUAL
	banksel	SYSTEMP2
	movf	SysTemp2,W,BANKED
	iorwf	SysTemp1,W,BANKED
	movwf	SysTemp3,BANKED
	iorwf	SysByteTempX,W,ACCESS
	movwf	SysTemp2,BANKED
	btfss	SysTemp2,0,BANKED
	bra	ENDIF64
;WIZ_Idle(WizWdSock) = 0
	lfsr	0,WIZ_IDLE
	banksel	WIZWDSOCK
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_LastState(WizWdSock) = WizWdState
	lfsr	0,WIZ_LASTSTATE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	WIZWDSTATE,INDF0
;Exit Sub
	banksel	0
	return
;End If
ENDIF64
;If WizWdState = WIZ_SOCK_ESTABLISHED Then
	movlw	23
	banksel	WIZWDSTATE
	subwf	WIZWDSTATE,W,BANKED
	btfss	STATUS, Z,ACCESS
	bra	ENDIF65
;If WIZ_ConnOf(WizWdSock) <> 0 Then
	movff	WIZWDSOCK,WIZCOSOCK
	banksel	0
	call	FN_WIZ_CONNOF
	banksel	WIZ_CONNOF
	movf	WIZ_CONNOF,F,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF69
;WIZ_Idle(WizWdSock) = 0
	lfsr	0,WIZ_IDLE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_LastState(WizWdSock) = WizWdState
	lfsr	0,WIZ_LASTSTATE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	WIZWDSTATE,INDF0
;Exit Sub
	banksel	0
	return
;End If
ENDIF69
;End If
ENDIF65
;If WizWdState <> WIZ_LastState(WizWdSock) Then
	lfsr	0,WIZ_LASTSTATE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movf	INDF0,W,ACCESS
	subwf	WIZWDSTATE,W,BANKED
	btfsc	STATUS, Z,ACCESS
	bra	ENDIF66
;WIZ_Idle(WizWdSock) = 0
	lfsr	0,WIZ_IDLE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	clrf	INDF0,ACCESS
;WIZ_LastState(WizWdSock) = WizWdState
	lfsr	0,WIZ_LASTSTATE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	WIZWDSTATE,INDF0
;Exit Sub
	banksel	0
	return
;End If
ENDIF66
;WIZ_Idle(WizWdSock)++
	lfsr	0,WIZ_IDLE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	POSTINC0,SysArrayTemp2
	banksel	SYSARRAYTEMP2
	incf	SysArrayTemp2,W,BANKED
	movwf	SysArrayTemp1,BANKED
	lfsr	0,WIZ_IDLE
	banksel	WIZWDSOCK
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	SysArrayTemp1,POSTINC0
;If WIZ_Idle(WizWdSock) = TCP_IDLE_S Then WIZ_Command WizWdSock, WIZ_CMD_DISCON
	lfsr	0,WIZ_IDLE
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movlw	10
	subwf	INDF0,W,ACCESS
	btfss	STATUS, Z,ACCESS
	bra	ENDIF67
;If WIZ_Idle(WizWdSock) = TCP_IDLE_S Then WIZ_Command WizWdSock, WIZ_CMD_DISCON
	movff	WIZWDSOCK,WIZCMDSOCK
	movlw	8
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;If WIZ_Idle(WizWdSock) = TCP_IDLE_S Then WIZ_Command WizWdSock, WIZ_CMD_DISCON
ENDIF67
;If WIZ_Idle(WizWdSock) >= TCP_IDLE_S + 5 Then
	lfsr	0,WIZ_IDLE
	banksel	WIZWDSOCK
	movf	WIZWDSOCK,W,BANKED
	addwf	AFSR0,F,ACCESS
	movlw	0
	addwfc	AFSR0_H,F,ACCESS
	movff	INDF0,SysBYTETempA
	movlw	15
	movwf	SysBYTETempB,ACCESS
	banksel	0
	call	SYSCOMPLESSTHAN
	comf	SysByteTempX,F,ACCESS
	btfss	SysByteTempX,0,ACCESS
	bra	ENDIF68
;WIZ_Command WizWdSock, WIZ_CMD_CLOSE
	movff	WIZWDSOCK,WIZCMDSOCK
	movlw	16
	banksel	WIZCMD
	movwf	WIZCMD,BANKED
	banksel	0
	call	WIZ_COMMAND
;WIZ_ResetSocket WizWdSock
	movff	WIZWDSOCK,WIZRSSOCK
	call	WIZ_RESETSOCKET
;End If
ENDIF68
	return

;********************************************************************************

;Source: WIZ_Driver.h (257)
WIZ_WRITE
;One byte to a register
;Dim WizWrJunk As Byte
;WIZ_Start WizWrSock, WizWrBlk, WizWrAddr, 1, 1
	movff	WIZWRSOCK,WIZSOCK
	movff	WIZWRBLK,WIZBLK
	movff	WIZWRADDR,WIZOFF
	movff	WIZWRADDR_H,WIZOFF_H
	movlw	1
	banksel	WIZRW
	movwf	WIZRW,BANKED
	movlw	1
	banksel	WIZLEN
	movwf	WIZLEN,BANKED
	clrf	WIZLEN_H,BANKED
	banksel	0
	rcall	WIZ_START
;HWSPITransfer WizWrData, WizWrJunk
	movff	WIZWRDATA,SPITXDATA
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZWRJUNK
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
;WIZ_SpiCheck
	bra	WIZ_SPICHECK

;********************************************************************************

;Source: WIZ_Driver.h (309)
WIZ_WRITE16
;A 16-bit register, high byte first
;Dim WizW16Junk As Byte
;WIZ_Start WizW16Sock, WizW16Blk, WizW16Addr, 1, 2
	movff	WIZW16SOCK,WIZSOCK
	movff	WIZW16BLK,WIZBLK
	movff	WIZW16ADDR,WIZOFF
	movff	WIZW16ADDR_H,WIZOFF_H
	movlw	1
	banksel	WIZRW
	movwf	WIZRW,BANKED
	movlw	2
	banksel	WIZLEN
	movwf	WIZLEN,BANKED
	clrf	WIZLEN_H,BANKED
	banksel	0
	rcall	WIZ_START
;HWSPITransfer WizW16Data_H, WizW16Junk
	movff	WIZW16DATA_H,SPITXDATA
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZW16JUNK
;HWSPITransfer [byte]WizW16Data, WizW16Junk
	movff	WIZW16DATA,SPITXDATA
	call	HWSPITRANSFER
	movff	SPIRXDATA,WIZW16JUNK
;WIZ_CS = 1
	bsf	LATA,5,ACCESS
	return

;********************************************************************************

;Source: picas.h (7)
FN__HEXPICAS
;_HexPICAS(0) = 2
	movlw	2
	banksel	SYS_HEXPICAS_0
	movwf	SYS_HEXPICAS_0,BANKED
;dim SysStringTemp as byte
;Low nibble
;SysStringTemp = SysValTemp And 0x0F
	movlw	15
	banksel	SYSVALTEMP
	andwf	SYSVALTEMP,W,BANKED
	movwf	SYSSTRINGTEMP,BANKED
;If SysStringTemp > 9 Then SysStringTemp = SysStringTemp + 7
	sublw	9
	btfsc	STATUS, C,ACCESS
	bra	ENDIF364
;If SysStringTemp > 9 Then SysStringTemp = SysStringTemp + 7
	movlw	7
	addwf	SYSSTRINGTEMP,F,BANKED
;If SysStringTemp > 9 Then SysStringTemp = SysStringTemp + 7
ENDIF364
;_HexPICAS(2) = SysStringTemp + 48
	movlw	48
	addwf	SYSSTRINGTEMP,W,BANKED
	banksel	SYS_HEXPICAS_2
	movwf	SYS_HEXPICAS_2,BANKED
;Get high nibble
;For SysStringTemp = 1 to 4
;Legacy method
	banksel	SYSSTRINGTEMP
	clrf	SYSSTRINGTEMP,BANKED
SysForLoop31
	incf	SYSSTRINGTEMP,F,BANKED
;Rotate SysValTemp Right
	rrcf	SYSVALTEMP,F,BANKED
;Next
	movlw	4
	subwf	SYSSTRINGTEMP,W,BANKED
	btfss	STATUS, C,ACCESS
	bra	SysForLoop31
SysForLoopEnd31
;SysStringTemp = SysValTemp And 0x0F
	movlw	15
	andwf	SYSVALTEMP,W,BANKED
	movwf	SYSSTRINGTEMP,BANKED
;If SysStringTemp > 9 Then SysStringTemp = SysStringTemp + 7
	sublw	9
	btfsc	STATUS, C,ACCESS
	bra	ENDIF366
;If SysStringTemp > 9 Then SysStringTemp = SysStringTemp + 7
	movlw	7
	addwf	SYSSTRINGTEMP,F,BANKED
;If SysStringTemp > 9 Then SysStringTemp = SysStringTemp + 7
ENDIF366
;_HexPICAS(1) = SysStringTemp + 48
	movlw	48
	addwf	SYSSTRINGTEMP,W,BANKED
	banksel	SYS_HEXPICAS_1
	movwf	SYS_HEXPICAS_1,BANKED
	banksel	0
	return

;********************************************************************************


 END

#
# This is all of the combat messages used by combat.c
# Note: all %d values will be filled with a number greater than 1
#
# Truly Generic strings (no need for gender/number issues)
#
{100}{}{Você precisa de %d pontos de ação.}
{101}{}{Sem munição.}
{102}{}{Alvo fora do alcance.}
{103}{}{O combate não pode terminar com criaturas hostis por perto.}
{104}{}{Sua mira está bloqueada.}
{105}{}{Você não pode usar armas com ambos os braços incapacitados.}
{106}{}{Você não pode usar armas de duas mãos com um braço incapacitado.}
{107}{}{Você não tem força suficiente para usar esta arma de forma adequada.}
{108}{}{ e }
#
# Combat Flag Strings (all of these happen to you, the MALE player)
#
{200}{}{nocauteado(a)}
{201}{}{derrubado(a)}
{202}{}{incapacitou sua perna esquerda}
{203}{}{incapacitou sua perna direita}
{204}{}{incapacitou seu braço esquerdo}
{205}{}{incapacitou seu braço direito}
{206}{}{cegado(a)}
{207}{}{foi morto}
{208}{}{atingido(a)}
{209}{}{crítico}
{210}{}{em chamas}
{211}{}{teve sua armadura trespassada}
{212}{}{sua arma explodiu}
{213}{}{sua arma foi destruída}
{214}{}{sua arma caiu}
{215}{}{perdeu seu próximo turno}
{216}{}{acertou a si mesmo}
{217}{}{perdeu o resto da sua munição}
{218}{}{disparou um tiro que falhou}
{219}{}{feriu a si mesmo}
{220}{}{acertou aleatoriamente}
{221}{}{incapacitou um membro aleatório}
{222}{}{atingido por fragmentos}
#
# Combat Flag Strings (all of these happen to you, the FEMALE player)
#
{250}{}{nocauteada}
{251}{}{derrubada}
{252}{}{incapacitou sua perna esquerda}
{253}{}{incapacitou sua perna direita}
{254}{}{incapacitou seu braço esquerdo}
{255}{}{incapacitou seu braço direito}
{256}{}{cegada}
{257}{}{foi morta}
{258}{}{atingida}
{259}{}{crítico}
{260}{}{em chamas}
{261}{}{teve sua armadura trespassada}
{262}{}{sua arma explodiu}
{263}{}{sua arma foi destruída}
{264}{}{sua arma caiu}
{265}{}{perdeu seu próximo turno}
{266}{}{acertou a si mesma}
{267}{}{perdeu o resto da sua munição}
{268}{}{disparou um tiro que falhou}
{269}{}{feriu a si mesma}
{270}{}{acertou aleatoriamente}
{271}{}{incapacitou um membro aleatório}
{272}{}{atingido por fragmentos}
#
# Combat Flag Strings (all of these happen to a male)
#
{300}{}{nocauteado(a)}
{301}{}{derrubado(a)}
{302}{}{incapacitou sua perna esquerda}
{303}{}{incapacitou sua perna direita}
{304}{}{incapacitou seu braço esquerdo}
{305}{}{incapacitou seu braço direito}
{306}{}{cegado(a)}
{307}{}{foi morto}
{308}{}{atingido(a)}
{309}{}{crítico}
{310}{}{em chamas}
{311}{}{teve sua armadura trespassada}
{312}{}{sua arma explodiu}
{313}{}{sua arma foi destruída}
{314}{}{sua arma caiu}
{315}{}{perdeu seu próximo turno}
{316}{}{acertou a si mesmo}
{317}{}{perdeu o resto da sua munição}
{318}{}{disparou um tiro que falhou}
{319}{}{feriu a si mesmo}
{320}{}{acertou aleatoriamente}
{321}{}{incapacitou um membro aleatório}
{322}{}{atingido por fragmentos}
#
# Combat Flag Strings (all of these happen to a female)
#
{400}{}{nocauteada}
{401}{}{derrubada}
{402}{}{incapacitou sua perna esquerda}
{403}{}{incapacitou sua perna direita}
{404}{}{incapacitou seu braço esquerdo}
{405}{}{incapacitou seu braço direito}
{406}{}{cegada}
{407}{}{foi morta}
{408}{}{atingida}
{409}{}{crítico}
{410}{}{em chamas}
{411}{}{teve sua armadura trespassada}
{412}{}{sua arma explodiu}
{413}{}{sua arma foi destruída}
{414}{}{sua arma caiu}
{415}{}{perdeu seu próximo turno}
{416}{}{acertou a si mesma}
{417}{}{perdeu o resto da sua munição}
{418}{}{disparou um tiro que falhou}
{419}{}{feriu a si mesma}
{420}{}{acertou aleatoriamente}
{421}{}{incapacitou um membro aleatório}
{422}{}{atingida por fragmentos}
#
# Miscellaneous combat messages (all of these happen to you, the male player)
# Note: the first %s will be replaced by the value of line 506, which
#          should be the language's equivalent to 2nd person male singular,
#          which is "You" in English. The first letter of line 506 should
#          be capitalized, since it will start a sentence.
#       the second %s (if there is one) is the hit location, which
#          will be a string from the section Hit Locations starting
#          in the 1000's in this file, with the exception of line 509
#          where the second %s is the name of another creature
{506}{}{Você}
{509}{}{Ops! %s foi atingido em vez de %s!}
{511}{}{%s foi atingido criticamente %s com %d pontos de dano}
{512}{}{%s foi atingido %s com %d pontos de dano}
{513}{}{%s foi atingido com %d pontos de dano}
{514}{}{%s errou criticamente}
{515}{}{%s errou}
{520}{}{%s foi atingido criticamente com %d pontos de dano}
{521}{}{%s foi atingido criticamente %s com 1 ponto de dano}
{522}{}{%s foi atingido %s com 1 ponto de dano}
{523}{}{%s foi atingido com 1 ponto de dano}
{524}{}{%s foi atingido criticamente com 1 ponto de dano}
{525}{}{%s foi atingido criticamente %s sem nenhum dano}
{526}{}{%s foi atingido %s sem nenhum dano}
{527}{}{%s foi atingido sem nenhum dano}
{528}{}{%s foi atingido criticamente sem nenhum dano}
{533}{}{%s errou criticamente e sofreu 1 ponto de dano}
{534}{}{%s errou criticamente e sofreu %d pontos de dano}
#
# Miscellaneous combat messages (all of these happen to you, the female player)
# Note: the first %s will be replaced by the value of line 556, which
#          should be the language's equivalent to 2nd person female singular,
#          which is "You" in English. The first letter of line 556 should
#          be capitalized, since it will start a sentence.
#       the second %s (if there is one) is the hit location, which
#          will be a string from the section Hit Locations starting
#          in the 1000's in this file, with the exception of line 559
#          where the second %s is the name of another creature
{556}{}{Você}
{559}{}{Ops! %s foi atingida em vez de %s!}
{561}{}{%s foi atingida criticamente %s com %d pontos de dano}
{562}{}{%s foi atingida %s com %d pontos de dano}
{563}{}{%s foi atingida com %d pontos de dano}
{564}{}{%s errou criticamente}
{565}{}{%s errou}
{570}{}{%s foi atingida criticamente com %d pontos de dano}
{571}{}{%s foi atingida criticamente %s com 1 ponto de dano}
{572}{}{%s foi atingida %s com 1 ponto de dano}
{573}{}{%s foi atingida com 1 ponto de dano}
{574}{}{%s foi atingida criticamente com 1 ponto de dano}
{575}{}{%s foi atingida criticamente %s sem nenhum dano}
{576}{}{%s foi atingida %s sem nenhum dano}
{577}{}{%s foi atingida sem nenhum dano}
{578}{}{%s foi atingida criticamente sem nenhum dano}
{583}{}{%s errou criticamente e sofreu 1 ponto de dano}
{584}{}{%s errou criticamente e sofreu %d pontos de dano}
#
# Miscellaneous combat messages (all of these happen to a male)
# Note: the first %s is the name of the male creature
#       the second %s (if there is one) is the hit location, which
#          will be a string from the section Hit Locations starting
#          in the 1000's in this file, with the exception of line 609
#          where the second %s is the name of another creature
#
{608}{}{Ops! %s foi atingido em vez de você!}
{609}{}{Ops! %s foi atingido em vez de %s!}
{611}{}{%s foi atingido criticamente %s com %d pontos de dano}
{612}{}{%s foi atingido %s com %d pontos de dano}
{613}{}{%s foi atingido com %d pontos de dano}
{614}{}{%s errou criticamente}
{615}{}{%s errou}
{620}{}{%s foi atingido criticamente com %d pontos de dano}
{621}{}{%s foi atingido criticamente %s com 1 ponto de dano}
{622}{}{%s foi atingido %s com 1 ponto de dano}
{623}{}{%s foi atingido com 1 ponto de dano}
{624}{}{%s foi atingido criticamente com 1 ponto de dano}
{625}{}{%s foi atingido criticamente %s sem nenhum dano}
{626}{}{%s foi atingido %s sem nenhum dano}
{627}{}{%s foi atingido sem nenhum dano}
{628}{}{%s foi atingido criticamente sem nenhum dano}
{633}{}{%s errou criticamente e sofreu 1 ponto de dano}
{634}{}{%s errou criticamente e sofreu %d pontos de dano}
#
# Miscellaneous combat messages (all of these happen to a female)
# Note: the first %s is the name of the female creature
#       the second %s (if there is one) is the hit location, which
#          will be a string from the section Hit Locations starting
#          in the 1000's in this file, with the exception of line 709
#          where the second %s is the name of another creature
#
{708}{}{Ops! %s foi atingida em vez de você!}
{709}{}{Ops! %s foi atingida em vez de %s!}
{711}{}{%s foi atingida criticamente %s com %d pontos de dano}
{712}{}{%s foi atingida %s com %d pontos de dano}
{713}{}{%s foi atingida com %d pontos de dano}
{714}{}{%s errou criticamente}
{715}{}{%s errou}
{720}{}{%s foi atingida criticamente com %d pontos de dano}
{721}{}{%s foi atingida criticamente %s com 1 ponto de dano}
{722}{}{%s foi atingida %s com 1 ponto de dano}
{723}{}{%s foi atingida com 1 ponto de dano}
{724}{}{%s foi atingida criticamente com 1 ponto de dano}
{725}{}{%s foi atingida criticamente %s sem nenhum dano}
{726}{}{%s foi atingida %s sem nenhum dano}
{727}{}{%s foi atingida sem nenhum dano}
{728}{}{%s foi atingida criticamente sem nenhum dano}
{733}{}{%s errou criticamente e sofreu 1 ponto de dano}
{734}{}{%s errou criticamente e sofreu %d pontos de dano}
#
# Hit Locations (by art_num alias)
#
# regular humans
#
{1110}{}{na cabeça}
{1111}{}{no braço esquerdo}
{1112}{}{no braço direito}
{1113}{}{no torso}
{1114}{}{na perna direita}
{1115}{}{na perna esquerda}
{1116}{}{nos olhos}
{1117}{}{na virilha}
{1118}{}{no corpo}
#
# Brahmin (Mutant 2-Headed Cows)
#
{1150}{}{na cabeça}
{1151}{}{na perna traseira esquerda}
{1152}{}{na perna traseira direita}
{1153}{}{no torso}
{1154}{}{na perna dianteira direita}
{1155}{}{na perna dianteira esquerda}
{1156}{}{nos olhos}
{1157}{}{no úbere}
{1158}{}{no corpo}
#
# dogs
#
{1160}{}{na cabeça}
{1161}{}{na pata traseira}
{1162}{}{na pata traseira}
{1163}{}{no corpo}
{1164}{}{na pata dianteira}
{1165}{}{na pata dianteira}
{1166}{}{nos olhos}
{1167}{}{na virilha}
{1168}{}{no corpo}
#
# Mr. Handy
#
{1170}{}{na CPU}
{1171}{}{no manipulador}
{1172}{}{no manipulador}
{1173}{}{na estrutura}
{1174}{}{no motivador}
{1175}{}{no motivador}
{1176}{}{nos sensores}
{1177}{}{no regulador}
{1178}{}{no corpo}
#
# Super Mutants
#
{1180}{}{na cabeça}
{1181}{}{no braço esquerdo}
{1182}{}{no braço direito}
{1183}{}{no torso}
{1184}{}{na perna direita}
{1185}{}{na perna esquerda}
{1186}{}{nos olhos}
{1187}{}{na virilha}
{1188}{}{no corpo}
#
# Mole-Rat
#
{1190}{}{na cabeça}
{1191}{}{na pata esquerda}
{1192}{}{na pata direita}
{1193}{}{no corpo}
{1194}{}{na perna direita}
{1195}{}{na perna esquerda}
{1196}{}{nos olhos}
{1197}{}{na virilha}
{1198}{}{no corpo}
#
# big humans and mutants
#
{1210}{}{na cabeça}
{1211}{}{no braço esquerdo}
{1212}{}{no braço direito}
{1213}{}{no torso}
{1214}{}{na perna direita}
{1215}{}{na perna esquerda}
{1216}{}{nos olhos}
{1217}{}{na virilha}
{1218}{}{no corpo}
#
# Radscorpion
#
{1220}{}{na cabeça}
{1221}{}{no ferrão}
{1222}{}{na garra}
{1223}{}{na carapaça}
{1224}{}{nas patas dianteiras}
{1225}{}{nas patas traseiras}
{1226}{}{nos olhos}
{1227}{}{no cérebro}
{1228}{}{no corpo}
#
# Floater
#
{1230}{}{na cabeça}
{1231}{}{na boca}
{1232}{}{na boca dianteira}
{1233}{}{no corpo}
{1234}{}{na bolsa de flutuação}
{1235}{}{na cauda}
{1236}{}{no gânglio}
{1237}{}{no ovipositor}
{1238}{}{no corpo}
#
# masrat? a rat perhaps?
#
{1240}{}{na cabeça}
{1241}{}{na pata esquerda}
{1242}{}{na pata direita}
{1243}{}{no corpo}
{1244}{}{na perna direita}
{1245}{}{na perna esquerda}
{1246}{}{nos olhos}
{1247}{}{na virilha}
{1248}{}{no corpo}
#
# Centaur
#
{1250}{}{na cabeça}
{1251}{}{no braço esquerdo}
{1252}{}{no braço direito}
{1253}{}{no corpo}
{1254}{}{na perna direita}
{1255}{}{na perna esquerda}
{1256}{}{nos olhos}
{1257}{}{na virilha}
{1258}{}{no corpo}
#
# human midgets and children
#
{1270}{}{na cabeça}
{1271}{}{no braço esquerdo}
{1272}{}{no braço direito}
{1273}{}{no torso}
{1274}{}{na perna direita}
{1275}{}{na perna esquerda}
{1276}{}{nos olhos}
{1277}{}{na virilha}
{1278}{}{no corpo}
#
# Overseer
#
{1460}{}{na cabeça}
{1461}{}{no braço esquerdo}
{1462}{}{no braço direito}
{1463}{}{no torso}
{1464}{}{na perna direita}
{1465}{}{na perna esquerda}
{1466}{}{nos olhos}
{1467}{}{na virilha}
{1468}{}{no corpo}
#
# Gizmo
#
{1490}{}{na cabeça}
{1491}{}{no braço esquerdo}
{1492}{}{no braço direito}
{1493}{}{no torso}
{1494}{}{na perna direita}
{1495}{}{na perna esquerda}
{1496}{}{nos olhos}
{1497}{}{na virilha}
{1498}{}{no corpo}
#
# The Master!
#
{1500}{}{na cabeça}
{1501}{}{???}
{1502}{}{???}
{1503}{}{na estrutura}
{1504}{}{???}
{1505}{}{???}
{1506}{}{nos olhos}
{1507}{}{na CPU}
{1508}{}{no corpo}
#
# Death Claw
#
{1510}{}{na cabeça}
{1511}{}{no braço esquerdo}
{1512}{}{no braço direito}
{1513}{}{no torso}
{1514}{}{na perna direita}
{1515}{}{na perna esquerda}
{1516}{}{nos olhos}
{1517}{}{na virilha}
{1518}{}{no corpo}
#
# Mantis
#
{1520}{}{na cabeça}
{1521}{}{na perna raptorial}
{1522}{}{na perna raptorial}
{1523}{}{no abdome}
{1524}{}{nas pernas}
{1525}{}{nas asas}
{1526}{}{nos olhos}
{1527}{}{no metatórax}
{1528}{}{no corpo}
#
# Robobrain
#
{1530}{}{na CPU}
{1531}{}{no manipulador}
{1532}{}{no manipulador}
{1533}{}{na estrutura}
{1534}{}{no motivador}
{1535}{}{no motivador}
{1536}{}{nos sensores}
{1537}{}{no regulador}
{1538}{}{no corpo}
#
# Eyeball (Robot)
#
{1540}{}{na CPU}
{1541}{}{no manipulador}
{1542}{}{no manipulador}
{1543}{}{na estrutura}
{1544}{}{no motivador}
{1545}{}{no motivador}
{1546}{}{nos sensores}
{1547}{}{no regulador}
{1548}{}{no corpo}
#
# Mutant Pig Rat (small Mole-Rat)
#
{1550}{}{na cabeça}
{1551}{}{na pata esquerda}
{1552}{}{na pata direita}
{1553}{}{no corpo}
{1554}{}{na perna direita}
{1555}{}{na perna esquerda}
{1556}{}{nos olhos}
{1557}{}{na virilha}
{1558}{}{no corpo}
#
# Deathclaw Egg
#
{1580}{}{na casca}
{1581}{}{na casca}
{1582}{}{na casca}
{1583}{}{na casca}
{1584}{}{na casca}
{1585}{}{na casca}
{1586}{}{na casca}
{1587}{}{na casca}
{1588}{}{no corpo}

#
# Critical Hit Messages
#
# 5000 series - men (including generics)
#
{5000}{}{ e realmente dói}
{5001}{}{. Um ferimento sério é infligido}
{5002}{}{ sem defesa da armadura}
{5003}{}{. O ataque danoso o deixa inconsciente}
{5004}{}{. O golpe o derruba no chão}
{5005}{}{. O forte golpe na cabeça o deixa inconsciente}
{5006}{}{. O ataque esmaga a têmpora. Boa noite, lindão}
{5007}{}{, a morte é instantânea}
{5008}{}{, causando um grave cotovelo de tenista}
{5009}{}{, empurrando o braço para o lado}
{5010}{}{, deixando um grande hematoma}
{5011}{}{, inutilizando o braço esquerdo}
{5012}{}{, deixando o braço esquerdo pendurado apenas pela pele}
{5013}{}{. Esse braço agora parece um toco ensanguentado}
{5014}{}{, incapacitando o braço direito}
{5015}{}{. Seu braço direito é pulverizado por este golpe poderoso}
{5016}{}{ em um golpe contundente}
{5017}{}{ atravessando a armadura}
{5018}{}{, infligindo uma dose extra de dano}
{5019}{}{ sem armadura, derrubando o combatente no chão}
{5020}{}{ tirando-lhe o ar, ele desaba no chão fora de combate}
{5021}{}{. Infelizmente, sua espinha agora está claramente visível pela frente}
{5022}{}{ causando um grande dano em sua perna}
{5023}{}{, derrubando-o no chão como um pino de boliche em uma partida de liga}
{5024}{}{, jogando-o ao chão e inutilizando aquela perna}
{5025}{}{, mandando o joelho para a cidade vizinha. Ele cai}
{5026}{}{. A dor intensa de perder uma perna o faz desistir}
{5027}{}{ infligindo alguma dor extra}
{5028}{}{ causando cegueira, infelizmente para ele}
{5029}{}{, e sem proteção ali, causando dor séria}
{5030}{}{, e cegando-o com um golpe atordoante}
{5031}{}{. A perda de um olho é demais para ele, e ele cai no chão}
{5032}{}{, infelizmente, ele está ocupado demais sentindo o ar fresco no cérebro para notar a morte se aproximando}
{5033}{}{. Ai! Isso deve ter doído}
{5034}{}{, e ele também não está usando um protetor genital}
{5035}{}{ e sem proteção, ele cai gemendo de agonia}
{5036}{}{. A dor é demais para ele, e ele desaba como um boneco de pano}
{5037}{}{. Ele murmura "Mamãe", enquanto seus olhos se reviram para o fundo da cabeça}
#
# series 5100 - women
#
{5100}{}{ e realmente dói}
{5101}{}{. Um ferimento sério é infligido}
{5102}{}{ sem armadura}
{5103}{}{. O ataque danoso a deixa inconsciente}
{5104}{}{. O golpe a derruba no chão}
{5105}{}{. O forte golpe na cabeça a deixa inconsciente}
{5106}{}{. O ataque esmaga a têmpora dela. Boa noite, lindeza}
{5107}{}{, a morte é instantânea}
{5108}{}{, causando um grave cotovelo de tenista}
{5109}{}{, empurrando o braço para o lado}
{5110}{}{, deixando um grande hematoma}
{5111}{}{, inutilizando o braço esquerdo}
{5112}{}{. O braço esquerdo está mal preso ao seu ombro}
{5113}{}{. Esse braço agora parece um toco ensanguentado}
{5114}{}{, incapacitando o braço direito}
{5115}{}{. Seu braço direito é transformado em carne moída pelo golpe}
{5116}{}{ em um golpe contundente}
{5117}{}{ perfurando suas defesas}
{5118}{}{, infligindo uma dose extra de dano}
{5119}{}{ sem armadura, derrubando a lutadora no chão}
{5120}{}{ tirando-lhe o ar, ela desaba no chão}
{5121}{}{. Infelizmente, seus órgãos principais estão expostos à luz}
{5122}{}{ causando um grande dano em sua perna}
{5123}{}{, derrubando-a como um péssimo encontro às cegas}
{5124}{}{, derrubando-a e inutilizando aquela perna}
{5125}{}{, mandando o joelho para a cidade vizinha. Ela toma o caminho rápido para o chão}
{5126}{}{. Ela grita de dor pela perna quebrada}
{5127}{}{ infligindo alguma dor extra}
{5128}{}{ causando cegueira. Ela faz uma careta}
{5129}{}{, e sem proteção ali, causando dor séria}
{5130}{}{. A ferida causa cegueira severa, como se existisse outro tipo}
{5131}{}{. Ela desmaia pelo golpe cegante}
{5132}{}{, infelizmente, ela não tem tempo de rezar para seus deuses antes de encontrá-los}
{5133}{}{. Ela aguenta como um homem. Ou seja, dói}
{5134}{}{, derrubando-a no chão}
{5135}{}{. Seus dias férteis estão em perigo enquanto ela desaba em um monte mole}
#
# series 5200 - children
#
{5200}{}{. A criancinha começa a chorar}
{5201}{}{. Inconsciente, a criança pequena cai no chão}
{5202}{}{. Ai!}
{5203}{}{. O golpe acerta em cheio, e a criança fica inconsciente}
{5204}{}{, sacudindo a criança pequena como um boneco de pano}
{5205}{}{. O braço esquerdo dessa criança agora tem um dodói}
{5206}{}{, desequilibrando a criança pequena}
{5207}{}{, quebrando aquele braço com um estalo alto. As lágrimas começam a rolar}
{5208}{}{, quebrando facilmente aquele braço como se fosse um pedacinho de doce}
{5209}{}{. O braço direito começa a inchar, como um balão}
{5210}{}{, e começa a chorar}
{5211}{}{ em um ponto sensível}
{5212}{}{. O ataque a um órgão vital derruba a criança}
{5213}{}{, derrubando a criancinha como se fosse um brinquedo}
{5214}{}{. Agora, essa jovem criança nunca realmente experimentará a vida}
{5215}{}{, infligindo um corte profundo}
{5216}{}{. O ataque derruba a criança e quebra a perna}
{5217}{}{, causando grande dano à criança pequena}
{5218}{}{. A criança olha para cima e começa a chorar}
{5219}{}{, o que cega a criança}
{5220}{}{, esmagando o nariz juvenil}
{5221}{}{. Um corte aparece acima dos olhos e o sangue começa a jorrar}
{5222}{}{, o que abre um olho como uma uva explodindo. A criança parece perplexa}
{5223}{}{ causando cegueira. A jovem criança cai no chão}
{5224}{}{, o golpe continua até o pequeno cérebro}
{5225}{}{. A criança parece confusa e atordoada}
{5226}{}{, derrubando esse jovem alvo no chão}
#
# series 5300 - Super Mutants
#
{5300}{}{, ferindo o poderoso mutante}
{5301}{}{, atingindo um ponto vital}
{5302}{}{, atingindo um ponto vital e derrubando o gigante no chão}
{5303}{}{. O gigante mutante olha ao redor por um momento, e então desaba no chão}
{5304}{}{. A cabeça explode como uma enorme melancia sanguinolenta}
{5305}{}{, ferindo severamente o poderoso mutante}
{5306}{}{, fazendo o gigante passar um momento xingando o universo}
{5307}{}{, atingindo um nervo e forçando o gigante a segurar o braço de dor}
{5308}{}{. O golpe quebra o cotovelo e provavelmente não deve ter sido nada agradável}
{5309}{}{, quebrando o braço grosso e espalhando sangue mutante pelo chão}
{5310}{}{, fazendo o gigante vacilar por um momento e então cair como uma árvore derrubada}
{5311}{}{, e litros de vísceras espirram para o chão}
{5312}{}{, fazendo o gigante voar para o chão}
{5313}{}{. O mutante vacila e cai, sua perna mal conseguindo sustentá-lo}
{5314}{}{, atingindo um local vital. O mutante desaba sob uma perna quebrada}
{5315}{}{. A dor da perna quebrada é demais para o poderoso gigante}
{5316}{}{, quase cegando o mutante}
{5317}{}{, cegando o mutante agora furioso}
{5318}{}{, quase cegando o mutante, mas desequilibrando-o}
{5319}{}{. O mutante cego vacila para trás, despreparado para o próximo ataque}
{5320}{}{, cegando o mutante agora inconsciente}
{5321}{}{. Os olhos do mutante brilham por um momento, e então a luz se apaga - permanentemente}
#
# series 5400 - Ghouls
#
{5400}{}{. O ghoul fica surpreso e não se defende desse ataque}
{5401}{}{. Esse golpe enterra o ghoul}
{5402}{}{. A mão do ghoul atordoado se abre}
{5403}{}{, passando por sua armadura e atingindo uma articulação crítica}
{5404}{}{, passando por sua armadura e cortando o braço fora}
{5405}{}{. O ghoul se move da forma errada no momento errado e perde um olho}
{5406}{}{. O ghoul não está usando armadura ali}
{5407}{}{, e sem armadura, o ghoul fica cego}
{5408}{}{, fazendo o ghoul parecer confuso em seus últimos momentos}
#
# series 5500 - Brahmin
#
{5500}{}{, derrubando a grande fera no chão}
{5501}{}{, atordoando ambos os cérebros e derrubando o animal gigante}
{5502}{}{. A vaca mutante dá um berro alto e assustado}
{5503}{}{, quebrando uma das pernas do Brahmin}
{5504}{}{, ferindo seriamente a vaca mutante}
{5505}{}{, penetrando facilmente o couro grosso da fera gigante}
{5506}{}{, atravessando direto ambos os corações da vaca mutante}
{5507}{}{, cegando ambos os pares de olhos com um único golpe}
{5508}{}{, cegando ambas as cabeças e atordoando a vaca mutante}
{5509}{}{, cegando completamente o Brahmin e nocauteando-o}
{5510}{}{, o grande bovino mutante cambaleia por um momento}
{5511}{}{. O Brahmin treme de raiva}
{5512}{}{. O Brahmin bufa de dor}
{5513}{}{. O Brahmin está muito chateado com este ataque totalmente devastador}
#
# series 5600 - Radscorpions
#
{5600}{}{, fazendo o Radscorpion voar de costas}
{5601}{}{, separando a cabeça da carapaça}
{5602}{}{, danificando seriamente o ferrão}
{5603}{}{, causando um grande dano nas garras}
{5604}{}{. O golpe passa pelas fendas da dura carapaça do Radscorpion}
{5605}{}{, perfurando a dura carapaça sem parar}
{5606}{}{, passando pela armadura natural e derrubando o Radscorpion}
{5607}{}{. O Radscorpion não consegue lidar com uma nova sensação, como órgãos internos faltando}
{5608}{}{, fazendo o escorpião voar e incapacitando algumas de suas patas}
{5609}{}{. O ataque corta uma articulação desprotegida na pata, decepando-a}
{5610}{}{, ferindo gravemente e cegando a criatura mutante}
{5611}{}{, indo quase até o cérebro. Isso sim é esmagar um inseto}
{5612}{}{, quase penetrando até o cérebro, mas cegando a criatura em vez disso}
{5613}{}{. O ataque é maligno e muito sofisticado para essa simples criatura}
{5614}{}{. Se fosse humano, você juraria que está bem irritado}
{5615}{}{, deixando a pobre criatura sem sentidos}
{5616}{}{, cravando o cérebro no chão}
#
# series 5700 - Rats
#
{5700}{}{. O crânio do roedor emite vários sons não saudáveis}
{5701}{}{, esmagando o crânio do roedor como um saco de papel molhado}
{5702}{}{, e a pata esquerda agora parece um pouco achatada}
{5703}{}{. A pata esquerda do rato é arrancada}
{5704}{}{. A pata direita está seriamente danificada}
{5705}{}{, arrancando a pata direita}
{5706}{}{. O rato está seriamente ferido por este ataque}
{5707}{}{, ferindo gravemente o rato e jogando-o para os lados}
{5708}{}{, espalhando o rato pelo chão}
{5709}{}{, incapacitando a pata direita}
{5710}{}{, fazendo um grande buraco na pata esquerda}
{5711}{}{, causando dano extra devido à localização sensível}
{5712}{}{, convocando esta criatura para o grande caçador de ratos no céu}
#
# series 5800 - Floaters
#
{5800}{}{, o flutuador cai no chão}
{5801}{}{, o flutuador cai no chão, aparentemente sem vida}
{5802}{}{, com sérias consequências para a continuidade da existência da criatura}
{5803}{}{, atordoando a criatura repulsiva}
{5804}{}{, atingindo um ponto sensível ali e atordoando o flutuador}
{5805}{}{. O golpe faz o flutuador tremer violentamente em um jato carmesim}
{5806}{}{, o golpe causando algum tipo de reação violenta na criatura}
{5807}{}{. O flutuador de repente explode em chamas}
{5808}{}{, então ele se sacode violentamente e treme como um pudim surpresa}
{5809}{}{, com o golpe atingindo um ponto sensível}
{5810}{}{. A criatura está obviamente agitada}
#
# series 5900 - Centaurs
#
{5900}{}{, empurrado como um hábito ruim, o centauro cai e fica atordoado}
{5901}{}{, quando o golpe atinge um ponto crítico}
{5902}{}{, causando uma enorme falha neurológica}
{5903}{}{, atordoando-o com seu ataque violento}
{5904}{}{, incapacitando o braço}
{5905}{}{, atingindo um ponto crítico e incapacitando o braço}
{5906}{}{, derrubando a criatura e incapacitando a perna}
{5907}{}{, atordoando o centauro enquanto é derrubado com a perna incapacitada}
{5908}{}{, cegando uma cabeça}
{5909}{}{, surpreendendo o centauro. Ele tropeça cegamente por um momento}
{5910}{}{, surpreendendo o centauro. Ele desaba em um monte}
{5911}{}{, surpreendendo o centauro. Ele desaba em um monte de gosma}
{5912}{}{. O ataque não foi tão eficaz quanto poderia ter sido}
#
# series 6000 - Robots
#
{6000}{}{, infligindo alguns danos estruturais}
{6001}{}{, faíscas voam e o robô perde momentaneamente o controle}
{6002}{}{, atingindo um componente crítico e forçando o robô a sair de controle}
{6003}{}{, atingindo um componente crítico e causando uma enorme falha}
{6004}{}{. O robô tenta compensar}
{6005}{}{. O robô se esforça para compensar}
{6006}{}{, atingindo alguma parte-chave e causando danos pesados}
{6007}{}{, infligindo danos estruturais pesados}
{6008}{}{, atingindo um componente crítico e causando danos severos}
{6009}{}{. O robô treme sob esse ataque intenso}
{6010}{}{, desmantelando o robô}
{6011}{}{. O robô tenta compensar, mas falha, caindo no chão}
{6012}{}{. O robô se esforça sob a pressão, caindo no chão}
{6013}{}{, quebrando as lentes do sensor}
#
# series 6100 - Dogs
#
{6100}{}{, derrubando o cachorro no chão}
{6101}{}{, bem na fuça}
{6102}{}{. O cachorro cai, mas ainda está respirando}
{6103}{}{, o animal tosse e solta um jato de sangue}
{6104}{}{, incapacitando a perna}
{6105}{}{, incapacitando a perna. O animal tenta ficar de pé, mas não consegue}
{6106}{}{. O animal cego uiva de dor}
{6107}{}{, castrando o pobre animal}
#
# series 6200 - Manti
#
{6200}{}{, derrubando este inseto mutante}
{6201}{}{, que desaba}
{6202}{}{. O louva-a-deus pensa se vai seguir vivendo}
{6203}{}{, incapacitando o membro}
{6204}{}{, fazendo o louva-a-deus lamber as feridas e segurar o membro torto}
{6205}{}{, ultrapassando a armadura quitinosa}
{6206}{}{. O louva-a-deus solta um grito nada humano}
{6207}{}{, derrubando o louva-a-deus. Um membro fica dobrado, todo torto}
{6208}{}{, rasgando as asas}
{6209}{}{, passando pela armadura de quitina e jogando o louva-a-deus longe}
{6210}{}{, cegando o inseto com um golpe preciso}
#
# series 6300 - Deathclaw
#
{6300}{}{. Até essa besta parece abalada por esse ataque atordoante}
{6301}{}{, passando pelas enormes garras para atingir o monstro. O Deathclaw treme e rosna}
{6302}{}{. O resultado é um dano enorme nos olhos do Deathclaw}
#
# series 6400 - The Master
#
{6400}{}{, rompendo as defesas bio-orgânicas}
{6401}{}{, causando sérios problemas para o Mestre}
{6402}{}{, rompendo as defesas bio-orgânicas e colocando pressão no Mestre}
{6403}{}{, atordoando o Mestre com um plano ofensivo sólido}
{6404}{}{, causando uma sobrecarga de proporções cataclísmicas nos sistemas do Mestre}
{6405}{}{. O ataque contra o Mestre parece causar menos dano do que deveria}
{6406}{}{. O golpe passa pelas defesas bio-orgânicas e chega a cegar o Mestre}
#
# series 6500 - The Player
#
{6500}{}{. Você vai ter uma dor de cabeça amanhã, se sobreviver até lá}  
{6501}{}{. Sua armadura não oferece proteção contra este golpe bem mirado}  
{6502}{}{. Você sente a dor por um momento, e então a escuridão toma você..}  
{6503}{}{, passando pela sua armadura. O golpe te derruba}  
{6504}{}{, o choque faz sua visão escurecer. Depois de um momento, você percebe que sua visão não voltou}  
{6505}{}{. Você tem uma boa visão do seu corpo enquanto sua cabeça voa pelo ar}  
{6506}{}{. Surpreendentemente, o dano não parece pior do que o normal}  
{6507}{}{, te atordoando por um momento}  
{6508}{}{. Sinta a dor}  
{6509}{}{. O ataque deixa seu braço inútil}  
{6510}{}{, passando pela sua armadura. O golpe quebra os ossos do seu braço como madeira podre}  
{6511}{}{, passando pela sua armadura. Seu braço agora pende frouxamente ao seu lado}  
{6512}{}{. O hematoma ficará bonito, e talvez as cicatrizes sejam boas para uma conversa de festa}  
{6513}{}{, esmagando seus órgãos internos. Tudo o que você pode fazer é gorgolejar sangue}  
{6514}{}{, te mandando de pernas para o ar}  
{6515}{}{, te lançando pelos ares e quebrando sua perna}  
{6516}{}{, derretendo através da sua armadura. O golpe te derruba e machuca seriamente seu joelho}  
{6517}{}{. A dor da sua perna quebrada te deixa inconsciente}  
{6518}{}{. O golpe doloroso faz você se contrair, mas não faz mais nada}  
{6519}{}{. Infelizmente para você, ele também causa perda imediata da visão}  
{6520}{}{. Você leva um momento para limpar o sangue dos seus olhos}  
{6521}{}{, passando pela sua armadura. Você fica paralisado(a) ao perceber que não pode mais ver}  
{6522}{}{. Você sente uma sensação estranha na sua cabeça. Você percebe que é a morte cerebral iminente}  
{6523}{}{, fazendo você se encolher}  
{6524}{}{. Você protege a virilha e cai no chão de dor}  
{6525}{}{. A dor é suficiente para te nocautear}  
{6526}{}{. Não há palavras suficientes no universo para descrever a dor que você está sentindo neste momento}

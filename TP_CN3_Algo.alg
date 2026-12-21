<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="AFFICHER nombre_secret" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2lignes="" F2para="" F2defaut="" F2etat="inactif"/>
    <repere repetat="inactif" repcode="-10#10#-10#10#2#2"/>
    <param nbDecimales="8" totalAffichages="1000" arrondiAuto="vrai" totalBoucles="5000000" maxBoucle="500000" epaisseurLigne="2" epaisseurPoint="2"/>
    <item algoitem="FONCTIONS_UTILISEES" code="200#declarationfonctions"/>
    <item algoitem="VARIABLES" code="100#declarationsvariables">
        <item algoitem="nombre_secret EST_DU_TYPE NOMBRE" code="1#NOMBRE#nombre_secret"/>
        <item algoitem="proposition EST_DU_TYPE NOMBRE" code="1#NOMBRE#proposition"/>
        <item algoitem="essais EST_DU_TYPE NOMBRE" code="1#NOMBRE#essais"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="nombre_secret PREND_LA_VALEUR ALGOBOX_ALEA_ENT(1,100)" code="5#nombre_secret#ALGOBOX_ALEA_ENT(1,100)#pasliste"/>
        <item algoitem="AFFICHER &quot;Je pense à un nombre entre 1 et 100.&quot;" code="4#Je pense à un nombre entre 1 et 100.#0"/>
        <item algoitem="essais PREND_LA_VALEUR 0" code="5#essais#0#pasliste"/>
        <item algoitem="TANT_QUE (proposition!=nombre_secret ET essais&lt;10) FAIRE" code="15#proposition!=nombre_secret ET essais&lt;10">
            <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
            <item algoitem="LIRE proposition" code="2#proposition#pasliste"/>
            <item algoitem="essais PREND_LA_VALEUR essais+1" code="5#essais#essais+1#pasliste"/>
            <item algoitem="SI (proposition&lt;nombre_secret) ALORS" code="6#proposition&lt;nombre_secret">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;Trop petit&quot;" code="4#Trop petit#0"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="SI (proposition>nombre_secret) ALORS" code="6#proposition>nombre_secret">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;Trop grand&quot;" code="4#Trop grand#0"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
        </item>
        <item algoitem="SI (proposition==nombre_secret) ALORS" code="6#proposition==nombre_secret">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Bravo tu as trouvé&quot;" code="4#Bravo tu as trouvé#0"/>
            <item algoitem="AFFICHER &quot;Nombre d'essais :&quot;" code="4#Nombre d'essais :#0"/>
            <item algoitem="AFFICHER essais" code="3#essais#0#pasliste"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="AFFICHER &quot;Perdu ! Le nombre était :&quot;" code="4#Perdu ! Le nombre était :#0"/>
                <item algoitem="AFFICHER nombre_secret" code="3#nombre_secret#0#pasliste"/>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>

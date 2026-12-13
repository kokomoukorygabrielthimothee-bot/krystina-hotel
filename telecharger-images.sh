#!/bin/bash
# Copie en local les photos du site actuel (krystina-hotel.com) dans assets/img/.
# A lancer depuis ce dossier :  bash telecharger-images.sh
# Le script va lentement (une image toutes les 3 s) pour ne pas déclencher
# la protection anti-DDoS de l'hébergeur. Il peut être relancé sans risque :
# les images déjà présentes sont ignorées.
cd "$(dirname "$0")"
BASE="https://krystina-hotel.com/wp-content/uploads/"
UA="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36"
ok=0; ko=0
while read -r p; do
  [ -z "$p" ] && continue
  dest="assets/img/$p"
  if [ -s "$dest" ] && ! file "$dest" | grep -q HTML; then continue; fi
  mkdir -p "$(dirname "$dest")"
  if curl -sfL -A "$UA" "$BASE$p" -o "$dest.tmp" && ! file "$dest.tmp" | grep -q HTML; then
    mv "$dest.tmp" "$dest"; ok=$((ok+1)); echo "OK   $p"
  else
    rm -f "$dest.tmp"; ko=$((ko+1)); echo "ECHEC $p"
  fi
  sleep 3
done <<'LIST'
2023/08/Chambres.jpeg
2023/08/logo-2_Plan-de-travail-1-scaled-1-600x82.png
2023/08/logo-Bonanjo-08_color-bw-mobile-600x334.png
2026/01/caseouest.jpg
2026/01/cropped-favicon-192x192.png
2026/02/Bar2.jpeg
2026/02/Buffet-petit-dej1.jpeg
2026/02/Buffet.jpeg
2026/02/Cafe.jpeg
2026/02/Chutes_de_la_Lobe.jpg
2026/02/Cocktail-1.jpeg
2026/02/Cocktails-2.jpeg
2026/02/Cocktails-3.jpeg
2026/02/Cocktails-Trio.jpeg
2026/02/Confitures-faites-maison.jpeg
2026/02/Ekom_falls.jpg
2026/02/Fruits-Nature.jpeg
2026/02/G53A1061-scaled.jpg
2026/02/G53A1063-scaled.jpg
2026/02/G53A1082-scaled.jpg
2026/02/G53A1101-scaled.jpg
2026/02/G53A1126-1-scaled.jpg
2026/02/G53A1126-scaled.jpg
2026/02/G53A1139-scaled.jpg
2026/02/G53A1150-scaled.jpg
2026/02/G53A1152-scaled.jpg
2026/02/G53A9451-scaled.jpg
2026/02/G53A9512-scaled.jpg
2026/02/G53A9557.jpg-scaled.jpeg
2026/02/G53A9598-scaled.jpg
2026/02/G53A9600-scaled.jpg
2026/02/G53A9622-scaled.jpg
2026/02/Hall-2-1.jpeg
2026/02/Hall.jpeg
2026/02/Hall2.jpeg
2026/02/Jus-de-fruits-naturels-.jpeg
2026/02/Menu2.jpeg
2026/02/Menu3.jpeg
2026/02/Menus1.jpeg
2026/02/Miniardises-patissieres.jpeg
2026/02/Navet3.jpeg
2026/02/Pain-fait-maison.jpeg
2026/02/Parc-ntional-de-Korup.jpg
2026/02/Rhumsiki_Trekking10.jpg
2026/02/Salle-de-fitness-1.jpeg
2026/02/Salle-de-fitness.jpeg
2026/02/Tarte.jpeg
2026/02/down-beach.jpg
2026/02/paysage-des-monts-bana-bangangte-bangou.jpg
2026/03/ACCUEIL-12.jpg-scaled.jpeg
2026/03/ACCUEIL-2.jpg-scaled.jpeg
2026/03/Chambre2.jpeg
2026/03/Chambre3.jpeg
2026/03/Chambre4.jpeg
2026/03/Chambre5.jpeg
2026/03/Chambre6.jpeg
2026/03/Chambre7.jpeg
2026/03/Facad2-scaled.jpeg
2026/03/Facade-arriere-Piscine-scaled.jpeg
2026/03/G53A1113-scaled.jpg
2026/03/Navete1.jpeg
2026/03/Piscine-scaled.jpeg
2026/03/Piscine1.jpeg
2026/03/Piscine2.jpeg
2026/03/Piscine3.jpeg
2026/03/RESTO.jpg-scaled.jpeg
2026/03/Salle-5.jpeg
2026/03/Salle1.jpeg
2026/03/Salle2.jpeg
2026/03/Salle3.jpeg
2026/03/Salle4.jpeg
2026/03/bar-2.jpg-scaled.jpeg
2026/03/bar.jpg-scaled.jpeg
2026/03/chambre1.jpeg
2026/03/fitness.jpeg
2026/08/Promo-Krystina.jpg
2026/10/Amsa-1-e1791346865800.jpg
2026/10/Amsa-2.jpg
2026/10/Amsa-3-e1791346821490.jpg
2026/10/Anniv-Amsatou-30-09-26.mp4
2026/10/Anniv-Grace.mp4
2026/10/Grace-tof1.jpg
2026/01/cropped-favicon-192x192.png
LIST
echo "Terminé : $ok image(s) copiée(s), $ko échec(s)."
[ "$ko" -gt 0 ] && echo "En cas d'échecs, attendez quelques minutes puis relancez le script."

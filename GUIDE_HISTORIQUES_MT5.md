# Guide d'exportation des historiques MT5

Ce guide prépare les fichiers nécessaires au laboratoire historique d'AL-ZHIS TRADING AI. Il concerne uniquement les données de prix, pas l'historique des opérations du compte.

## 1. Choisir les marchés et périodes

Commence avec les symboles disponibles dans ton MT5 :
- EURUSD
- XAUUSD
- BTCUSD, si ton courtier le propose
- ETHUSD, si ton courtier le propose

Les noms peuvent varier selon le courtier : suffixes comme `.m`, `.pro` ou `.#`. Garde le nom exact dans le nom du fichier.

Pour comparer les unités de temps de ton approche, exporte séparément M5, M15 et H1. M1 peut être ajouté ensuite. Essaie d'obtenir plusieurs milliers de bougies par fichier, et non seulement le minimum technique de 250.

## 2. Exporter depuis MetaTrader 5

1. Ouvre MT5 sur l'ordinateur.
2. Affiche l'Observateur du marché avec Ctrl+M.
3. Fais un clic droit dans l'Observateur du marché, puis ouvre « Symboles ».
4. Sélectionne l'instrument voulu.
5. Ouvre l'onglet « Barres ».
6. Choisis l'unité de temps et la période disponibles.
7. Clique sur « Demander » et attends le chargement.
8. Clique sur « Exporter » ou « Exporter les barres ».
9. Enregistre le fichier au format CSV.
10. Recommence pour chaque symbole et chaque unité de temps.

La documentation MetaTrader confirme que l'historique des barres se demande dans la fenêtre des symboles, onglet Barres, puis s'exporte en CSV. La quantité disponible dépend de l'historique du serveur et du paramètre « Nombre max. de barres du graphique ».

## 3. Nommer les fichiers

Utilise un nom clair, par exemple :
- EURUSD_M5.csv
- EURUSD_M15.csv
- XAUUSD_M5.csv
- BTCUSD_H1.csv

Ne mélange pas plusieurs instruments dans un même fichier. Ne mélange pas plusieurs unités de temps dans un même fichier.

## 4. Importer dans le laboratoire

1. Ouvre AL-ZHIS TRADING AI.
2. Descends jusqu'à « Laboratoire historique multi-marchés ».
3. Clique sur « Importer plusieurs historiques ».
4. Sélectionne les CSV exportés.
5. Clique sur « Analyser les historiques importés ».

Le lecteur accepte les colonnes Open, High, Low et Close, avec les colonnes de date, heure et volume facultatives. Il accepte les séparateurs virgule, point-virgule et tabulation. Les exports MT5 avec les colonnes Date, Time, Open, High, Low, Close et Tick Volume sont pris en charge.

## 5. Contrôles avant de comparer

- Vérifie que les bougies sont dans l'ordre chronologique, de la plus ancienne à la plus récente.
- Vérifie que chaque fichier correspond à un seul symbole et une seule unité de temps.
- Évite les fichiers avec des trous importants ou des prix manifestement incorrects.
- Compare les frais et le slippage utilisés. Les valeurs du laboratoire sont des hypothèses, pas les coûts exacts de ton courtier.
- Une période de validation avec trop peu d'opérations ne permet pas de conclure.

## 6. Ce que les résultats signifient

Le laboratoire calcule des statistiques descriptives et teste une règle composite simplifiée. Il ne teste pas encore séparément les 120 variantes heuristiques. Un bon résultat sur un seul fichier ne prouve pas qu'une règle fonctionne sur d'autres périodes ou marchés.

Les bougies OHLC ne montrent pas l'ordre exact des mouvements à l'intérieur de chaque bougie. Le test applique donc une hypothèse prudente lorsque stop et objectif semblent touchés dans la même bougie.

## Documentation officielle

- [Aide MetaTrader 5 en français, téléchargement et export de l'historique](https://www.metatrader5.com/fr/terminal/help/trading/market_watch)

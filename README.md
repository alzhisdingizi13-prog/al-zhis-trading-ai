# AL-ZHIS TRADING AI

Prototype web d'analyse technique multi-stratégies, construit autour de SMC + Price Action et du scalping.

## Fonctionnalités
- 120 règles et variantes réparties en 9 familles.
- Confluence haussière, baissière ou neutre.
- Structure simplifiée : cassure, sweep de liquidité et FVG approximatif.
- EMA, RSI, ATR approximatif, momentum et volume.
- Données crypto publiques Binance pour BTCUSDT et ETHUSDT.
- Import CSV OHLC pour EURUSD, XAUUSD et autres marchés.
- Graphique, scores par famille et niveaux théoriques indicatifs.
- Interface française, responsive, sans dépendance ni clé API.

## Lancer
Ouvrir `index.html` dans un navigateur moderne. Le flux Binance nécessite Internet.

## CSV
En-têtes requis : `open,high,low,close`. `volume` et `time` sont facultatifs. Une ligne par bougie, dans l'ordre chronologique.

## Profil intégré
Scalping, M1/M5/M15, SMC + Price Action, BOS, CHoCH approximé, OB/FVG approximatifs, sweep, engulfing, rejets, momentum. Marchés visés : EURUSD, XAUUSD et BTCUSD/USDT.

## Limites
Les 120 entrées sont des règles et variantes heuristiques, pas 120 stratégies indépendantes validées statistiquement. Plusieurs règles partagent les mêmes données. Le score d'accord n'est pas une probabilité de réussite. Les détections SMC à partir des seules bougies OHLC restent approximatives. Binance ne fournit ici que les paires crypto listées. Aucun ordre n'est envoyé et aucun compte de courtage n'est connecté.

Le prototype sert à l'apprentissage et à l'analyse en démo. Avant tout usage réel, ajouter des tests historiques sans biais d'anticipation, frais, spreads, slippage, validation hors échantillon et contrôle de la qualité des données.

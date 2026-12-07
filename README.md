# AL-ZHIS TRADING AI

Prototype de plateforme d'analyse technique multi-stratégies, en français.

## Paramètres de travail
- Instruments ciblés : EUR/USD, XAU/USD et BTC/USD.
- Style : scalping.
- Unités de temps prévues : M1, M5 et M15.
- Méthodes : Smart Money Concepts et Price Action.
- Concepts : BOS, CHoCH, Order Blocks, FVG, liquidité, rejets et configurations de chandeliers.
- Biais : achat, vente ou neutre.
- Gestion du risque : capital paramétrable, risque paramétrable et ratios 1:2 ou 1:3.

## Fonctions du prototype
- 120 règles de confluence réparties en 9 familles : SMC, Price Action, tendance, momentum, volatilité, Fibonacci, volume, chartisme et sessions.
- Flux public Binance pour BTCUSDT et ETHUSDT.
- Import CSV OHLC pour les autres marchés et pour les historiques MT5 / TradingView.
- Diagnostic de structure, indicateurs, confluence par famille et registre des signaux.
- Calculateur de niveaux ATR, budget de risque et objectif théorique.
- Interface responsive en français.

## Lancer
Ouvrir `index.html` dans un navigateur moderne. Aucun compte, clé API privée ou abonnement n'est requis pour la version locale.

## Format CSV
Colonnes obligatoires : `open,high,low,close`. Colonnes facultatives : `time`, `volume`. Séparateur virgule ou point-virgule.

## Limites
Les 120 règles sont des variantes programmées, pas 120 stratégies indépendantes validées. Le score représente une confluence de règles, jamais une probabilité de gain. Les détections SMC basées uniquement sur OHLC sont des approximations. Les données crypto proviennent du flux public Binance; EUR/USD et XAU/USD nécessitent un CSV. Les calculs de risque ne déterminent pas automatiquement le lot exact, qui dépend du contrat, du courtier et de la devise du compte. Aucun backtest robuste, connexion courtier, ni passage d'ordre n'est fourni par ce prototype. Tester en simulation et vérifier les règles sur données historiques avant tout usage réel.

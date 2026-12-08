# AL-ZHIS TRADING AI

Prototype de recherche historique multi-marchés, avec interface française.

## Guide de collecte des données
Voir [GUIDE_HISTORIQUES_MT5.md](GUIDE_HISTORIQUES_MT5.md) pour exporter les bougies MT5 et les importer dans le laboratoire.

## Laboratoire historique
- Import de plusieurs fichiers CSV OHLC en une analyse.
- Mesures descriptives : autocorrélation des rendements, autocorrélation des rendements absolus et carrés, kurtosis excédentaire, regroupement de volatilité, ratio de volatilité extrême/médiane, asymétrie de volatilité baissière/haussière et drawdown.
- Backtest pédagogique d'une règle composite EMA 9/21/50 + confirmation Price Action (engulfing ou sweep simplifié).
- Découpage chronologique 70% développement / 30% validation.
- Entrée à l'ouverture de la bougie suivante, frais et slippage paramétrables.
- Hypothèse conservatrice : si stop et objectif sont touchés dans la même bougie, le stop est compté en premier.
- Métriques : nombre d'opérations, taux positif, rendement net, facteur de profit et drawdown maximal.

## Format CSV
En-têtes obligatoires : `open,high,low,close`. En-têtes facultatifs : `volume`, `time`, `date`, `datetime`, `timestamp`, `tick_volume`. Une bougie par ligne, ordre chronologique, séparateur virgule, point-virgule ou tabulation. Minimum 250 bougies par fichier. Chaque fichier est considéré comme un marché ou instrument distinct.

## Portée et limites
Aucun historique complet de tous les marchés n'est embarqué. Pour produire des résultats empiriques, l'utilisateur doit importer les fichiers historiques correspondant aux instruments et périodes voulus. Le flux public Binance de la page principale concerne seulement certaines paires crypto et n'est pas une base universelle de backtest.

Les diagnostics statistiques décrivent les séries importées, ils ne démontrent pas une règle prédictive. La règle composite est un prototype heuristique, pas une stratégie validée ni une recommandation d'investissement. Les données OHLC ne permettent pas de reconstruire exactement l'ordre intrabougie, le carnet d'ordres, le spread variable, les frais réels, le financement, les dividendes, les rollovers ou les glissements extrêmes. Le backtest ne doit pas être utilisé pour prendre des décisions financières.

Aucun ordre n'est envoyé. Aucun compte de courtage n'est connecté.

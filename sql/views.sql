---Vue complète transactions

CREATE VIEW v_transactions_full AS
SELECT
    t.id_transactions,
    t.montant,
    t.montant_eur,
    t.devise,
    t.type_operation,
    t.statut,

    c.id_client,
    c.score_credit,
    c.categorie_risque,

    s.nom_segment,

    p.nom_produit,
    p.categorie AS categorie_produit,

    a.nom_agence,

    tm.date_transaction,
    tm.annee,
    tm.mois,
    tm.trimestre

FROM transactions t
JOIN comptes co ON t.id_compte = co.id_compte
JOIN clients c ON co.id_client = c.id_client
JOIN segments s ON c.id_segment = s.id_segment
JOIN produits p ON t.id_produit = p.id_produit
JOIN agences a ON t.id_agence = a.id_agence
JOIN temps tm ON t.id_temps = tm.id_temps;

---Vue résumé client

CREATE VIEW v_client_summary AS
SELECT
    c.id_client,
    c.score_credit,
    COUNT(t.id_transactions) AS nb_transactions,
    SUM(t.montant_eur) AS total_euros
FROM clients c
JOIN comptes co ON c.id_client = co.id_client
JOIN transactions t ON co.id_compte = t.id_compte
GROUP BY c.id_client, c.score_credit;


---Vue clients à risque

CREATE VIEW v_risk_clients AS
SELECT
    id_client,
    score_credit,
    categorie_risque,
    taux_rejet
FROM clients
WHERE taux_rejet > 0.04;
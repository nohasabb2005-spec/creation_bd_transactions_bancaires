-- PERFORMANCE CLIENT
CREATE INDEX idx_clients_segment
ON clients(id_segment);

-- PERFORMANCE COMPTES
CREATE INDEX idx_comptes_client
ON comptes(id_client);

-- PERFORMANCE TRANSACTIONS
CREATE INDEX idx_transactions_compte
ON transactions(id_compte);

CREATE INDEX idx_transactions_agence
ON transactions(id_agence);

CREATE INDEX idx_transactions_temps
ON transactions(id_temps);

-- INDEX DATE (via table temps)
CREATE INDEX idx_temps_date
ON temps(date_transaction);
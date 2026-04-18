-- Set default value for ai_chat_webhook_url and update existing records
UPDATE clients 
SET ai_chat_webhook_url = 'http://localhost:5678/webhook/bcd89376-0b70-44cd-9948-0378acc19ec8'
WHERE ai_chat_webhook_url IS NULL OR ai_chat_webhook_url = '';

-- Set default for future records
ALTER TABLE clients 
ALTER COLUMN ai_chat_webhook_url 
SET DEFAULT 'http://localhost:5678/webhook/bcd89376-0b70-44cd-9948-0378acc19ec8';
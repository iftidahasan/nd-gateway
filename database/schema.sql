CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE organizations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(150) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE gateway_devices (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id UUID NOT NULL REFERENCES organizations(id),
  device_name VARCHAR(100) NOT NULL,
  device_uid VARCHAR(150) NOT NULL UNIQUE,
  manufacturer VARCHAR(100),
  model VARCHAR(150),
  android_version VARCHAR(50),
  app_version VARCHAR(30),
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  last_seen_at TIMESTAMPTZ,
  registered_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE device_tokens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  token_hash TEXT NOT NULL,
  expires_at TIMESTAMPTZ,
  revoked_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE device_sim_slots (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  slot_index SMALLINT NOT NULL CHECK (slot_index IN (0,1)),
  subscription_id INTEGER,
  carrier_name VARCHAR(100),
  sim_fingerprint TEXT,
  is_active BOOLEAN NOT NULL DEFAULT FALSE,
  sms_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  call_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(device_id, slot_index)
);

CREATE TABLE gateway_commands (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id UUID NOT NULL REFERENCES organizations(id),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  command_type VARCHAR(30) NOT NULL,
  payload JSONB NOT NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'QUEUED',
  priority SMALLINT NOT NULL DEFAULT 5,
  idempotency_key VARCHAR(150) NOT NULL,
  scheduled_at TIMESTAMPTZ,
  expires_at TIMESTAMPTZ,
  claimed_at TIMESTAMPTZ,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(organization_id, idempotency_key)
);

CREATE INDEX idx_gateway_commands_queue
  ON gateway_commands(device_id, status, priority, created_at);

CREATE TABLE command_attempts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  command_id UUID NOT NULL REFERENCES gateway_commands(id),
  attempt_number INTEGER NOT NULL,
  result_code VARCHAR(60),
  result_payload JSONB,
  attempted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(command_id, attempt_number)
);

CREATE TABLE sms_messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  command_id UUID REFERENCES gateway_commands(id),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  direction VARCHAR(10) NOT NULL CHECK (direction IN ('OUTGOING','INCOMING')),
  phone_number VARCHAR(25) NOT NULL,
  message_text TEXT,
  sim_slot SMALLINT,
  subscription_id INTEGER,
  status VARCHAR(30) NOT NULL,
  sent_at TIMESTAMPTZ,
  delivered_at TIMESTAMPTZ,
  error_code VARCHAR(60),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE incoming_sms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  sender_number VARCHAR(25),
  message_text TEXT,
  sim_slot SMALLINT,
  received_at TIMESTAMPTZ NOT NULL,
  source_fingerprint TEXT UNIQUE,
  synced_at TIMESTAMPTZ
);

CREATE TABLE call_sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  command_id UUID REFERENCES gateway_commands(id),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  phone_number VARCHAR(25) NOT NULL,
  sim_slot SMALLINT,
  subscription_id INTEGER,
  status VARCHAR(30) NOT NULL,
  started_at TIMESTAMPTZ,
  ended_at TIMESTAMPTZ,
  duration_seconds INTEGER,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE device_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  device_id UUID NOT NULL REFERENCES gateway_devices(id),
  event_type VARCHAR(60) NOT NULL,
  event_data JSONB,
  occurred_at TIMESTAMPTZ NOT NULL,
  synced_at TIMESTAMPTZ
);

CREATE TABLE gateway_audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id UUID NOT NULL REFERENCES organizations(id),
  actor_type VARCHAR(30) NOT NULL,
  actor_id VARCHAR(150),
  action VARCHAR(100) NOT NULL,
  resource_type VARCHAR(60),
  resource_id VARCHAR(150),
  metadata JSONB,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

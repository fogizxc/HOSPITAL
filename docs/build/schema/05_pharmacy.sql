-- Phase 5 (Phase 4 adds no tables). Pharmacy
CREATE TABLE medicine (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, generic_name text NOT NULL, brand_name text,
  formulation text NOT NULL, strength text, unit text NOT NULL, pack_size int, barcode text, hsn text, tax_rate_bp int NOT NULL DEFAULT 0, price_minor bigint NOT NULL,
  reorder_level numeric(12,3), active boolean NOT NULL DEFAULT true, version int NOT NULL DEFAULT 1, UNIQUE (organization_id, id), UNIQUE (organization_id, barcode));
CREATE TABLE stock_location (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, name text NOT NULL,
  kind text NOT NULL CHECK (kind IN ('pharmacy','store','ward','lab')), is_dispensing_destination boolean NOT NULL DEFAULT false,
  UNIQUE (organization_id, id), UNIQUE (branch_id, name), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE UNIQUE INDEX one_destination_per_branch ON stock_location (branch_id) WHERE is_dispensing_destination;
CREATE TABLE supplier (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, name text NOT NULL, gstin text, phone text, email text,
  active boolean NOT NULL DEFAULT true, UNIQUE (organization_id, id), UNIQUE (organization_id, name));
CREATE TABLE stock_batch (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, location_id uuid NOT NULL, medicine_id uuid NOT NULL,
  batch_no text NOT NULL, expiry date NOT NULL, unit_cost_minor bigint, qty_on_hand numeric(12,3) NOT NULL DEFAULT 0 CHECK (qty_on_hand >= 0),
  blocked boolean NOT NULL DEFAULT false, UNIQUE (organization_id, id), UNIQUE (location_id, medicine_id, batch_no),
  FOREIGN KEY (organization_id, location_id) REFERENCES stock_location (organization_id, id), FOREIGN KEY (organization_id, medicine_id) REFERENCES medicine (organization_id, id));
CREATE TABLE stock_ledger (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, batch_id uuid NOT NULL,
  movement text NOT NULL CHECK (movement IN ('receipt','dispense','return','transfer_out','transfer_in','adjustment','write_off')),
  qty_delta numeric(12,3) NOT NULL CHECK (qty_delta <> 0), source_type text NOT NULL, source_id uuid NOT NULL, reason text, actor uuid NOT NULL, approved_by uuid,
  at timestamptz NOT NULL DEFAULT now(), FOREIGN KEY (organization_id, batch_id) REFERENCES stock_batch (organization_id, id));
CREATE TABLE pharmacy_purchase (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, location_id uuid NOT NULL, supplier_id uuid NOT NULL, po_number text NOT NULL,
  status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','issued','partially_received','received','cancelled')), lines jsonb NOT NULL,
  version int NOT NULL DEFAULT 1, UNIQUE (organization_id, id), UNIQUE (organization_id, po_number),
  FOREIGN KEY (organization_id, location_id) REFERENCES stock_location (organization_id, id), FOREIGN KEY (organization_id, supplier_id) REFERENCES supplier (organization_id, id));
CREATE TABLE goods_receipt (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, purchase_id uuid NOT NULL, supplier_document_no text NOT NULL,
  received_by uuid NOT NULL, at timestamptz NOT NULL DEFAULT now(), UNIQUE (purchase_id, supplier_document_no),
  FOREIGN KEY (organization_id, purchase_id) REFERENCES pharmacy_purchase (organization_id, id));
CREATE TABLE pharmacy_order (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, location_id uuid NOT NULL, prescription_version_id uuid NOT NULL,
  patient_id uuid NOT NULL, status text NOT NULL DEFAULT 'received' CHECK (status IN ('received','reviewing','awaiting_patient','ready','partially_dispensed','dispensed','cancelled','rejected')),
  received_at timestamptz NOT NULL DEFAULT now(), acknowledged_by uuid, version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (prescription_version_id, location_id),
  FOREIGN KEY (organization_id, location_id) REFERENCES stock_location (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id),
  FOREIGN KEY (organization_id, prescription_version_id) REFERENCES prescription_version (organization_id, id));
CREATE TABLE dispense (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, order_id uuid NOT NULL, pharmacist_id uuid NOT NULL,
  at timestamptz NOT NULL DEFAULT now(), UNIQUE (organization_id, id), FOREIGN KEY (organization_id, order_id) REFERENCES pharmacy_order (organization_id, id));
CREATE TABLE dispense_item (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, dispense_id uuid NOT NULL, prescription_item_id uuid NOT NULL,
  batch_id uuid NOT NULL, quantity numeric(12,3) NOT NULL CHECK (quantity > 0), unit_price_minor bigint NOT NULL, returned_qty numeric(12,3) NOT NULL DEFAULT 0 CHECK (returned_qty <= quantity),
  UNIQUE (organization_id, id), FOREIGN KEY (organization_id, dispense_id) REFERENCES dispense (organization_id, id),
  FOREIGN KEY (organization_id, batch_id) REFERENCES stock_batch (organization_id, id), FOREIGN KEY (organization_id, prescription_item_id) REFERENCES prescription_item (organization_id, id));

BEGIN;

ALTER TABLE public.devices
  ADD COLUMN IF NOT EXISTS last_seen_at timestamptz;

ALTER TABLE public.reading_values
  ADD COLUMN IF NOT EXISTS is_simulated boolean NOT NULL DEFAULT false;

UPDATE public.reading_values AS value
SET is_simulated = true
FROM public.gait_readings AS reading
JOIN public.devices AS device ON device.id = reading.device_id
WHERE value.reading_id = reading.id
  AND device.device_code = 'DEMO-GAIT-001';

COMMIT;

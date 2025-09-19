
-- =============================
-- SAMPLE DATA INSERTS
-- =============================

-- Users
INSERT INTO users (user_id, username, display_name, email)
VALUES
  ('11111111-1111-1111-1111-111111111111', 'alice', 'Alice Johnson', 'alice@example.com'),
  ('22222222-2222-2222-2222-222222222222', 'bob', 'Bob Smith', 'bob@example.com'),
  ('33333333-3333-3333-3333-333333333333', 'carol', 'Carol Lee', 'carol@example.com');

-- Contacts (Alice has Bob & Carol in contacts)
INSERT INTO contacts (contact_id, owner_id, contact_user_id)
VALUES
  ('44444444-4444-4444-4444-444444444444', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222'),
  ('55555555-5555-5555-5555-555555555555', '11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333333');

-- Conversations (Alice & Bob direct, one group chat)
INSERT INTO conversations (conversation_id, type, title, created_by)
VALUES
  ('66666666-6666-6666-6666-666666666666', 'direct', NULL, '11111111-1111-1111-1111-111111111111'),
  ('77777777-7777-7777-7777-777777777777', 'group', 'Weekend Plans', '11111111-1111-1111-1111-111111111111');

-- Conversation Members
INSERT INTO conversation_members (conversation_id, user_id, role)
VALUES
  ('66666666-6666-6666-6666-666666666666', '11111111-1111-1111-1111-111111111111', 'member'),
  ('66666666-6666-6666-6666-666666666666', '22222222-2222-2222-2222-222222222222', 'member'),
  ('77777777-7777-7777-7777-777777777777', '11111111-1111-1111-1111-111111111111', 'admin'),
  ('77777777-7777-7777-7777-777777777777', '22222222-2222-2222-2222-222222222222', 'member'),
  ('77777777-7777-7777-7777-777777777777', '33333333-3333-3333-3333-333333333333', 'member');

-- Messages (direct chat Alice -> Bob, group chat messages)
INSERT INTO messages (message_id, conversation_id, sender_id, ciphertext, mime_type, created_at)
VALUES
  ('88888888-8888-8888-8888-888888888888', '66666666-6666-6666-6666-666666666666', '11111111-1111-1111-1111-111111111111', 'Hello Bob!', 'text/plain', now() - interval '5 minutes'),
  ('99999999-9999-9999-9999-999999999999', '77777777-7777-7777-7777-777777777777', '22222222-2222-2222-2222-222222222222', 'Hey, what are we doing this weekend?', 'text/plain', now() - interval '3 minutes'),
  ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '77777777-7777-7777-7777-777777777777', '33333333-3333-3333-3333-333333333333', 'Let''s go hiking!', 'text/plain', now() - interval '1 minute');

-- Deliveries (mark Alice->Bob message as delivered & read)
INSERT INTO deliveries (delivery_id, message_id, user_id, status, updated_at)
VALUES
  ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '88888888-8888-8888-8888-888888888888', '22222222-2222-2222-2222-222222222222', 'read', now());

-- Media (Carol sent an image in group chat)
INSERT INTO media (media_id, message_id, url, file_name, mime_type, size_bytes, width, height)
VALUES
  ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'https://cdn.example.com/media/hiking.jpg', 'hiking.jpg', 'image/jpeg', 245678, 1280, 720);

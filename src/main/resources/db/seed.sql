INSERT INTO users (email, password_hash, full_name, role) VALUES
('organizer@event.vn', 'pass1', 'Live Nation VN', 'ORGANIZER'),
('buyer1@gmail.com', 'pass2', 'Nguyen Van A', 'BUYER'),
('buyer2@gmail.com', 'pass3', 'Tran Thi B', 'BUYER');

INSERT INTO events (organizer_id, title, description, venue, event_start_at, event_end_at, status, max_tickets_per_user)
VALUES (
    1,
    'Indie Music Night 2026',
    'Đêm nhạc Acoustic & Indie ngoài trời',
    'Nhà thi đấu Nguyễn Du, TP.HCM',
    NOW() + INTERVAL '30 days',
    NOW() + INTERVAL '30 days 4 hours',
    'PUBLISHED',
    4
);

INSERT INTO ticket_tiers (event_id, name, price, total_quantity, available_quantity, sale_start_at, sale_end_at) VALUES
(1, 'Early Bird Standing', 450000.00, 10, 10, NOW() - INTERVAL '1 hour', NOW() + INTERVAL '7 days'),
(1, 'VIP Seating', 1200000.00, 5, 5, NOW() - INTERVAL '1 hour', NOW() + INTERVAL '7 days');


u = User.create!(email: 'demo@example.com', password: 'password', password_confirmation: 'password')
Claim.create!([
  { user: u, member_id: 'M123', provider_id: 'P900', amount_cents: 25000, diagnosis_code: 'Z00.0', service_date: Date.today - 5, status: 'submitted' },
  { user: u, member_id: 'M456', provider_id: 'P901', amount_cents: 7800,  diagnosis_code: 'R51',  service_date: Date.today - 2, status: 'approved' }
])
puts "Seeded demo user + 2 claims"

desc "Generate a magic login link. Usage: rake login_link EMAIL=you@example.com"
task login_link: :environment do
  email = ENV.fetch("EMAIL") { abort "Usage: rake login_link EMAIL=you@example.com" }
  user = User.find_by(email_address: email) || abort("User not found: #{email}")

  token = user.generate_token_for(:magic_link)
  host = Rails.application.config.action_mailer.default_url_options
  url = "http://#{host[:host]}:#{host.fetch(:port, 80)}/session?token=#{token}"

  puts url
end

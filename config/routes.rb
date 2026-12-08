require 'sidekiq/web'

Rails.application.routes.draw do
  scope 'api/watchdoge' do
    get 'dashboard/current_status'
    get 'dashboard/availability_history'
    get 'dashboard/homepage_status'
    get 'stats/jwt_usage/:jti', to: 'stats#jwt_usage'
    get 'stats/last_30_days_usage'
    get 'stats/last_year_usage'

    get 'stats/provider_availabilities' => 'provider_availabilities#index'
  end

  # Fermé par défaut : sans mot de passe configuré, aucune connexion n'est acceptée.
  Sidekiq::Web.use Rack::Auth::Basic do |user, password|
    expected = ENV['SIDEKIQ_PASSWORD'].to_s
    expected != '' &&
      ActiveSupport::SecurityUtils.secure_compare(user, ENV.fetch('SIDEKIQ_USER', 'admin')) &
        ActiveSupport::SecurityUtils.secure_compare(password, expected)
  end
  mount Sidekiq::Web => '/sidekiq'
end

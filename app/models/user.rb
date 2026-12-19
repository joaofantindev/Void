class User < ApplicationRecord
    has_secure_password

    normalizes :email, with: ->(e) { e.strip.downcase }
    validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
end

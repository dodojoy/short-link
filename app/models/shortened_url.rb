class ShortenedUrl < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true
  validates :short_code, uniqueness: true

  before_create :generate_short_code

  private

  def generate_short_code
    self.short_code = loop do
      code = SecureRandom.alphanumeric(6)
      break code unless ShortenedUrl.exists?(short_code: code)
    end
  end
end

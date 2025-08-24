class Note < ApplicationRecord
 MOODS = %w[hungry sleepy playful happy naughty sulking].freeze
  validates :content, length: { maximum: 140 }, allow_blank: true
  validates :mood, inclusion: { in: MOODS }, allow_blank: true
  validate :content_or_mood_present

  private
  def content_or_mood_present
    if content.blank? && mood.blank?
      errors.add(:base, "take note or select mood or either")
    end
  end
end

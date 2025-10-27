class Note < ApplicationRecord
  has_one_attached :photo

  MOODS = %w[hungry sleepy playful happy naughty sulking].freeze


  attribute :likes, :integer, default: 0

  before_validation :normalize_fields!

  validates :content, length: { maximum: 140 }, allow_blank: true
  validates :mood,    inclusion: { in: MOODS }, allow_blank: true
  validate  :content_or_mood_present
  validates :likes,   numericality: { greater_than_or_equal_to: 0 }

  scope :search, ->(q) {
    q = q.to_s.strip
    q.blank? ? all : where("LOWER(content) LIKE ?", "%#{q.downcase}%")
  }
  scope :with_mood, ->(m) { m.present? ? where(mood: m) : all }
  scope :with_period, ->(period) {
    case period
    when "today" then where("created_at >= ?", Time.zone.today.beginning_of_day)
    when "7d"    then where("created_at >= ?", 7.days.ago)
    when "30d"   then where("created_at >= ?", 30.days.ago)
    else all
    end
  }

  scope :ordered, ->(sort) {
    sort == "likes" ? order(likes: :desc, created_at: :desc) : order(created_at: :desc)
  }

  def self.moods_for_select
    [ [ "(all)", "" ] ] + MOODS.map { |m| [ m.humanize, m ] }
  end

  private

  private
  def normalize_fields!
    self.content = content.to_s.strip
    self.mood    = mood.to_s.strip.downcase.presence
    self.likes   = 0 if likes.nil?
  end

  def content_or_mood_present
    if content.blank? && mood.blank?
      errors.add(:base, "take note or select mood (either one is fine)")
      errors.add(:content, "can't be blank if mood is not selected")
      errors.add(:mood, "can't be blank if content is not provided")
    end
  end
end

class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"

  has_many :attendances, foreign_key: "attended_event_id", inverse_of: "attended_event"
  has_many :attendees, through: :attendances, foreign_key: "attendee_id"

  def self.past
    self.where(datetime: ...DateTime.current)
  end

  def self.upcoming
    self.where(datetime: DateTime.current..)
  end
end

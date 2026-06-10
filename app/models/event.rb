class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"

  has_many :attendances, foreign_key: "attended_event_id", inverse_of: "attended_event", dependent: :destroy
  has_many :attendees, through: :attendances, foreign_key: "attendee_id"
  
  default_scope { order(datetime: :asc) }
  scope :past, -> { where(datetime: ...DateTime.current) }
  scope :upcoming, -> { where(datetime: DateTime.current..) }
  scope :visible, -> { where(hidden: false) }
  scope :created_by, ->(user) { where(creator: user).order(datetime: :asc) }
  scope :attended_by, ->(user) { left_joins(:attendances).where(attendances: { attendee: user }) }
  scope :visible_by, ->(user) { attended_by(user).or(Event.created_by(user)).or(Event.visible) }
end

class AttendancesController < ApplicationController
  def create
    event = Event.find(params[:event_id])
    user = params[:email].present? ? User.find_by(email: params[:email]) : current_user
    if user.nil?
      redirect_to event, alert: "User not found"
      return
    elsif event.attendances.where(attendee: user).any?
      redirect_to event, alert: "User already joined"
      return
    elsif event.creator == user
      redirect_to event, alert: "Creator cannot join as attendee"
      return
    end

    @attendance = user.attendances.build(attended_event: event)
    if @attendance.save
      redirect_to event
    else
      redirect_to event, alert: "Unable to join event"
    end
  end

  def destroy
    @attendance = Attendance.find(params[:id])
    redirect_to @attendance.attended_event
    @attendance.destroy
  end
end

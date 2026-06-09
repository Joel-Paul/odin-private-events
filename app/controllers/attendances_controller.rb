class AttendancesController < ApplicationController
  def create
    @attendance = current_user.attendances.build(attended_event_id: params[:event_id])
    if @attendance.save
      redirect_to @attendance.attended_event
    else
      render events_url, status: :unprocessible_entity
    end
  end

  def destroy
    @attendance = Attendance.find(params[:id])
    redirect_to @attendance.attended_event
    @attendance.destroy
  end
end

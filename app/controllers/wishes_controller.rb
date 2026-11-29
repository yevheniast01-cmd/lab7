class WishesController < ApplicationController
  before_action :deny_students

  def new
  end

  def create
    @wish      = wish_params
    @teacher   = Teacher.find_by(id: @wish[:teacher_id])
    @time_slot = TimeSlot.find_by(id: @wish[:time_slot_id])
    render :result
  end

  private

  def wish_params
    params.require(:wish).permit(:teacher_id, :day, :time_slot_id, :comment)
  end

  def deny_students
    if current_user.student?
      redirect_to root_path, alert: "Wishes are available to teachers only."
    end
  end
end
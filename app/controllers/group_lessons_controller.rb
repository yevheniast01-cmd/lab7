class GroupLessonsController < ApplicationController
  before_action :require_dispatcher!
  before_action :set_study_group

  def create
    @lesson = @study_group.lessons.build(lesson_params)
    if @lesson.save
      redirect_to study_group_path(@study_group), notice: 'Lesson added to schedule'
    else
      redirect_to study_group_path(@study_group), alert: @lesson.errors.full_messages.to_sentence
    end
  end

  def destroy
    @study_group.lessons.find(params[:id]).destroy
    redirect_to study_group_path(@study_group), notice: 'Lesson deleted'
  end

  private

  def set_study_group
    @study_group = StudyGroup.find(params[:study_group_id])
  end

  def lesson_params
    params.require(:lesson).permit(:teacher_id, :subject_id, :classroom_id,
                                   :time_slot_id, :day_of_week, :week_type, :lesson_type)
  end
end
class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home, :about]
  def home
    @groups_count   = StudyGroup.count
    @teachers_count = Teacher.count
    @lessons_count  = Lesson.count
  end

  def about
  end
end
class PagesController < ApplicationController
  def home
    @groups_count   = StudyGroup.count
    @teachers_count = Teacher.count
    @lessons_count  = Lesson.count
  end

  def about
  end
end
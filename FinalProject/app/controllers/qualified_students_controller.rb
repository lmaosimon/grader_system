class QualifiedStudentsController < ApplicationController
  before_action :set_qualified_student, only: [:show, :edit, :update, :destroy]

  # GET /qualified_students
  # GET /qualified_students.json
  def index
    @qualified_students = QualifiedStudent.all
  end

  # GET /qualified_students/1
  # GET /qualified_students/1.json
  def show
  end

  # GET /qualified_students/new
  def new
    @qualified_student = QualifiedStudent.new
  end

  # GET /qualified_students/1/edit
  def edit
  end

  # POST /qualified_students
  # POST /qualified_students.json
  def create
    @qualified_student = QualifiedStudent.new(qualified_student_params)

    respond_to do |format|
      if @qualified_student.save
        format.html { redirect_to @qualified_student, notice: 'Qualified student was successfully created.' }
        format.json { render :show, status: :created, location: @qualified_student }
      else
        format.html { render :new }
        format.json { render json: @qualified_student.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /qualified_students/1
  # PATCH/PUT /qualified_students/1.json
  def update
    respond_to do |format|
      if @qualified_student.update(qualified_student_params)
        format.html { redirect_to @qualified_student, notice: 'Qualified student was successfully updated.' }
        format.json { render :show, status: :ok, location: @qualified_student }
      else
        format.html { render :edit }
        format.json { render json: @qualified_student.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /qualified_students/1
  # DELETE /qualified_students/1.json
  def destroy
    @qualified_student.destroy
    respond_to do |format|
      format.html { redirect_to qualified_students_url, notice: 'Qualified student was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_qualified_student
      @qualified_student = QualifiedStudent.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def qualified_student_params
      params.require(:qualified_student).permit(:course_id, :student_id, :student_id, :course_id)
    end
end

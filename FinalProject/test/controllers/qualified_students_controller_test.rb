require 'test_helper'

class QualifiedStudentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @qualified_student = qualified_students(:one)
  end

  test "should get index" do
    get qualified_students_url
    assert_response :success
  end

  test "should get new" do
    get new_qualified_student_url
    assert_response :success
  end

  test "should create qualified_student" do
    assert_difference('QualifiedStudent.count') do
      post qualified_students_url, params: { qualified_student: { course_id: @qualified_student.course_id, student_id: @qualified_student.student_id } }
    end

    assert_redirected_to qualified_student_url(QualifiedStudent.last)
  end

  test "should show qualified_student" do
    get qualified_student_url(@qualified_student)
    assert_response :success
  end

  test "should get edit" do
    get edit_qualified_student_url(@qualified_student)
    assert_response :success
  end

  test "should update qualified_student" do
    patch qualified_student_url(@qualified_student), params: { qualified_student: { course_id: @qualified_student.course_id, student_id: @qualified_student.student_id } }
    assert_redirected_to qualified_student_url(@qualified_student)
  end

  test "should destroy qualified_student" do
    assert_difference('QualifiedStudent.count', -1) do
      delete qualified_student_url(@qualified_student)
    end

    assert_redirected_to qualified_students_url
  end
end

require "application_system_test_case"

class QualifiedStudentsTest < ApplicationSystemTestCase
  setup do
    @qualified_student = qualified_students(:one)
  end

  test "visiting the index" do
    visit qualified_students_url
    assert_selector "h1", text: "Qualified Students"
  end

  test "creating a Qualified student" do
    visit qualified_students_url
    click_on "New Qualified Student"

    fill_in "Course", with: @qualified_student.course_id
    fill_in "Student", with: @qualified_student.student_id
    click_on "Create Qualified student"

    assert_text "Qualified student was successfully created"
    click_on "Back"
  end

  test "updating a Qualified student" do
    visit qualified_students_url
    click_on "Edit", match: :first

    fill_in "Course", with: @qualified_student.course_id
    fill_in "Student", with: @qualified_student.student_id
    click_on "Update Qualified student"

    assert_text "Qualified student was successfully updated"
    click_on "Back"
  end

  test "destroying a Qualified student" do
    visit qualified_students_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Qualified student was successfully destroyed"
  end
end

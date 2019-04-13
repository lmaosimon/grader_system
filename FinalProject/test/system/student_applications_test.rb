require "application_system_test_case"

class StudentApplicationsTest < ApplicationSystemTestCase
  setup do
    @student_application = student_applications(:one)
  end

  test "visiting the index" do
    visit student_applications_url
    assert_selector "h1", text: "Student Applications"
  end

  test "creating a Student application" do
    visit student_applications_url
    click_on "New Student Application"

    fill_in "Intrested", with: @student_application.intrested
    fill_in "Phone", with: @student_application.phone
    fill_in "Studentid", with: @student_application.studentID
    click_on "Create Student application"

    assert_text "Student application was successfully created"
    click_on "Back"
  end

  test "updating a Student application" do
    visit student_applications_url
    click_on "Edit", match: :first

    fill_in "Intrested", with: @student_application.intrested
    fill_in "Phone", with: @student_application.phone
    fill_in "Studentid", with: @student_application.studentID
    click_on "Update Student application"

    assert_text "Student application was successfully updated"
    click_on "Back"
  end

  test "destroying a Student application" do
    visit student_applications_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Student application was successfully destroyed"
  end
end

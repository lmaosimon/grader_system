class RegistrationsController < Devise::RegistrationsController
  private

  def sign_up_params
    params.require(:user).permit(:phone, :first_name, :last_name, :buck_id, :role, :email, :password, :password_confirmation)
  end

  def account_update_params
    params.require(:user).permit(:phone, :first_name, :last_name, :buck_id, :role, :email, :password, :password_confirmation, :current_password)
  end
end

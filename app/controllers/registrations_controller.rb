class RegistrationsController < ApplicationController
  before_action :redirect_if_logged_in, only: [:new, :create]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      flash[:notice] = "회원가입이 완료되었습니다! 주구장창에 오신 것을 환영합니다 🎉"
      redirect_to root_path
    else
      flash.now[:alert] = "회원가입에 실패했습니다. 다시 시도해주세요."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :name, :password, :password_confirmation, :phone, :address)
  end
end

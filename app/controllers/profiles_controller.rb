class ProfilesController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
    @recent_orders = @user.orders.recent.limit(5)
    @active_subscriptions = @user.subscriptions.active
    @upcoming_reservations = @user.reservations.upcoming.limit(3)
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    if @user.update(user_params)
      flash[:notice] = "프로필이 업데이트되었습니다."
      redirect_to profile_path
    else
      flash.now[:alert] = "프로필 업데이트에 실패했습니다."
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :phone, :address)
  end
end

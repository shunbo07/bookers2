class UsersController < ApplicationController
  allow_unauthenticated_access only: [:new, :create]
  before_action :ensure_correct_user, only: [:edit, :update]

  def index
    @users = User.all
    @book = Book.new
  end

  def show
    @user = User.find(params[:id])
    @books = @user.books
    @book = Book.new
  end

  def new
    @user = User.new
  end

def create
  @user = User.new(user_params)

  if @user.save
    start_new_session_for(@user)

    redirect_to user_path(@user),
                notice: "Welcome! You have signed up successfully."
  else
    render :new, status: :unprocessable_entity
  end
end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])

    if @user.update(user_params)
      redirect_to user_path(@user),
                  notice: "User was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(
      :name,
      :email_address,
      :password,
      :password_confirmation,
      :introduction,
      :profile_image
    )
  end

  def ensure_correct_user
    @user = User.find(params[:id])

    redirect_to user_path(Current.user) if @user != Current.user
  end
end
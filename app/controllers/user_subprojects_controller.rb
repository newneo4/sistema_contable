class UserSubprojectsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user_subproject, only: %i[ show edit update destroy ]

  # GET /user_subprojects or /user_subprojects.json
  def index
    @user_subprojects = UserSubproject.all
  end

  # GET /user_subprojects/1 or /user_subprojects/1.json
  def show
  end

  # GET /user_subprojects/new
  def new
    @user_subproject = UserSubproject.new
  end

  # GET /user_subprojects/1/edit
  def edit
  end

  # POST /user_subprojects or /user_subprojects.json
  def create
    @user_subproject = UserSubproject.new(user_subproject_params)

    respond_to do |format|
      if @user_subproject.save
        format.html { redirect_to @user_subproject, notice: "User subproject was successfully created." }
        format.json { render :show, status: :created, location: @user_subproject }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user_subproject.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /user_subprojects/1 or /user_subprojects/1.json
  def update
    respond_to do |format|
      if @user_subproject.update(user_subproject_params)
        format.html { redirect_to @user_subproject, notice: "User subproject was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @user_subproject }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user_subproject.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /user_subprojects/1 or /user_subprojects/1.json
  def destroy
    @user_subproject.destroy!

    respond_to do |format|
      format.html { redirect_to user_subprojects_path, notice: "User subproject was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user_subproject
      @user_subproject = UserSubproject.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_subproject_params
      params.expect(user_subproject: [ :user_id, :subproject_id ])
    end
end

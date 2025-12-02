class SubprojectsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_subproject, only: %i[ show edit update destroy ]
  layout "sidebar"

  # GET /subprojects or /subprojects.json
  def index
    @subprojects = Subproject.all
  end

  # GET /subprojects/1 or /subprojects/1.json
  def show
  end

  # GET /subprojects/new
  def new
    @subproject = Subproject.new
    @work_areas = WorkArea.all
  end

  def edit
    @work_areas = WorkArea.all
  end


  # POST /subprojects or /subprojects.json
  def create
    @subproject = Subproject.new(subproject_params)

    respond_to do |format|
      if @subproject.save
        format.html { redirect_to @subproject, notice: "Subproject was successfully created." }
        format.json { render :show, status: :created, location: @subproject }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @subproject.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /subprojects/1 or /subprojects/1.json
  def update
    respond_to do |format|
      if @subproject.update(subproject_params)
        format.html { redirect_to @subproject, notice: "Subproject was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @subproject }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @subproject.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /subprojects/1 or /subprojects/1.json
  def destroy
    @subproject.destroy!

    respond_to do |format|
      format.html { redirect_to subprojects_path, notice: "Subproject was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_subproject
      @subproject = Subproject.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def subproject_params
      params.expect(subproject: [ :work_area_id, :name, :description, :budget ])
    end
end

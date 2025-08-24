class NotesController < ApplicationController
  before_action :set_note, only: [ :edit, :update, :destroy ]
  def index
    @notes = Note.order(created_at: :desc) ; @note = Note.new
  end
  def new
    @note = Note.new
  end

  def create
    @note = Note.new(note_params)
    if @note.save
      # flash[:notice] = "theo's note saved!"
      # redirect_to notes_path, notice: "theo's note saved"
      respond_to do |format|
        format.turbo_stream { flash.now[:notice] = "theo's note saved" }   # ใช้ create.turbo_stream.erb
        format.html         { redirect_to notes_path, notice: "theo's note saved" }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          flash.now[:alert] = "leave a note or select theo's mood"
          render turbo_stream: turbo_stream.replace(
            "note_form",
            partial: "notes/form",
            locals: { note: @note }
          ), status: :unprocessable_entity
        end
        # สาขา HTML: โหลดหน้า new พร้อม errors
        format.html do
          flash.now[:alert] = "leave a note or select theo's mood"
          render :new, status: :unprocessable_entity
        end
      end
    end
  end

  def edit; end

  def update
    respond_to do |format|
      if @note.update(note_params)
        format.turbo_stream { flash.now[:notice] = "updated!" }            # ใช้ update.turbo_stream.erb
        format.html         { redirect_to notes_path, notice: "updated!" }
      else
        # ถ้าแก้ไขจากหน้า edit ธรรมดา → สาขา HTML พอ
        format.turbo_stream { flash.now[:alert] = "please try again"; render :edit, status: :unprocessable_entity }
        format.html         { flash.now[:alert] = "please try again"; render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @note.destroy
    respond_to do |format|
      format.turbo_stream { flash.now[:notice] = "deleted" }               # ใช้ destroy.turbo_stream.erb
      format.html         { redirect_to notes_path, notice: "deleted" }
    end
  end

  private

  def set_note
    @note = Note.find(params[:id])
  end

  def note_params
    params.require(:note).permit(:content, :mood)
  end
end

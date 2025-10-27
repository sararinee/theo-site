class NotesController < ApplicationController
  include ActionView::RecordIdentifier
  before_action :set_note, only: [ :edit, :update, :destroy, :like ]
  def index
    @note  = Note.new

    scope = Note.all
    scope = scope.with_mood(params[:mood]).search(params[:q])
    scope = case params[:sort]
    when "likes" then scope.order(likes: :desc, created_at: :desc)
    else               scope.order(created_at: :desc)
    end

    @per_page = (params[:per_page] || 10).to_i.clamp(1, 50)
    @page     = [ params[:page].to_i, 1 ].max

    @total = scope.count
    @pages = [ (@total.to_f / @per_page).ceil, 1 ].max
    @page  = [ @page, @pages ].min

    @notes = scope.limit(@per_page).offset((@page - 1) * @per_page)
  end

  def top
    @note  = Note.new

    scope = Note.all
    scope = scope.with_mood(params[:mood]).with_period(params[:period])
    scope = scope.order(likes: :desc, created_at: :desc)

    @per_page = (params[:per_page] || 10).to_i.clamp(1, 50)
    @page     = [ params[:page].to_i, 1 ].max

    @total = scope.count
    @pages = [ (@total.to_f / @per_page).ceil, 1 ].max
    @page  = [ @page, @pages ].min

    @notes = scope.limit(@per_page).offset((@page - 1) * @per_page)
  end

  def new
    @note = Note.new
  end

  def create
    @note = Note.new(note_params)
    if @note.save
      respond_to do |format|
        format.turbo_stream { flash.now[:notice] = "theo's note saved" }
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
        format.turbo_stream { flash.now[:notice] = "updated!" }
        format.html         { redirect_to notes_path, notice: "updated!" }
      else
        format.turbo_stream { flash.now[:alert] = "please try again"; render :edit, status: :unprocessable_entity }
        format.html         { flash.now[:alert] = "please try again"; render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @note.destroy
    respond_to do |format|
      format.turbo_stream { flash.now[:notice] = "deleted" }
      format.html         { redirect_to notes_path, notice: "deleted" }
    end
  end

  def like
    session[:liked_note_ids] ||= []
    liked_ids = session[:liked_note_ids].map(&:to_i)

    if liked_ids.include?(@note.id)
      @note.decrement!(:likes) if @note.likes > 0
      session[:liked_note_ids] = (liked_ids - [ @note.id ])
      @liked = false
    else
      @note.increment!(:likes)
      session[:liked_note_ids] = (liked_ids + [ @note.id ]).uniq
      @liked = true
    end

    respond_to do |format|
      format.turbo_stream do
        from_top = params[:from].to_s == "top" || request.referrer.to_s.include?("/notes/top")
        flash.now[:notice] = (@liked ? "Liked!" : "Unliked!")

        if from_top
          load_top_collection
          render turbo_stream: [
            turbo_stream.update("notes_list",
              partial: "notes/list"
            ),
            turbo_stream.update("flash", partial: "shared/flash")
          ]
        else
          render turbo_stream: [
            turbo_stream.replace(dom_id(@note), partial: "notes/note", locals: { note: @note }),
            turbo_stream.update("flash", partial: "shared/flash")
          ]
        end
      end

      format.html do
        redirect_back fallback_location: notes_path,
                      notice: (@liked ? "Liked!" : "Unliked!")
      end
    end
  end

  private

  def set_note
    @note = Note.find(params[:id])
  end

  def note_params
    params.require(:note).permit(:content, :mood, :photo)
  end

  def base_filters
    params.permit(:q, :mood, :sort, :period, :per_page, :page)
  end

  def load_index_collection
    scope = Note.all
    scope = scope.with_mood(params[:mood]).search(params[:q])
    scope = params[:sort] == "likes" ? scope.order(likes: :desc, created_at: :desc) : scope.order(created_at: :desc)

    @per_page = (params[:per_page] || 10).to_i.clamp(1, 50)
    @page     = [ params[:page].to_i, 1 ].max
    @total    = scope.count
    @pages    = [ (@total.to_f / @per_page).ceil, 1 ].max
    @page     = [ @page, @pages ].min
    @notes    = scope.limit(@per_page).offset((@page - 1) * @per_page)
  end

  def load_top_collection
    scope = Note.all
    scope = scope.with_mood(params[:mood]).with_period(params[:period])
    scope = scope.order(likes: :desc, created_at: :desc)

    @per_page = (params[:per_page] || 10).to_i.clamp(1, 50)
    @page     = [ params[:page].to_i, 1 ].max
    @total    = scope.count
    @pages    = [ (@total.to_f / @per_page).ceil, 1 ].max
    @page     = [ @page, @pages ].min
    @notes    = scope.limit(@per_page).offset((@page - 1) * @per_page)
  end
end

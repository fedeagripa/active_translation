module ActiveTranslate
  class EntriesController < ActionController::Base
    skip_before_action :verify_authenticity_token # If used as an internal API

    def create
      requested_locale = params[:locale]&.to_sym
  
      # Only proceed if the language is in our config
      if ActiveTranslate.config.supported_locales.include?(requested_locale)
        entry = Entry.find_or_create_by!(key: params[:key], locale: requested_locale) do |e|
          e.original_text = params[:text]
          e.context_path = params[:path]
        end
        
        TranslateJob.perform_later(entry.id) if entry.translated_text.blank?
      end

      head :ok
    end

    def update
      @entry = Entry.find(params[:id])
      if @entry.update(entry_params)
        respond_to do |format|
          format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(@entry), partial: "active_translate/entries/row", locals: { entry: @entry }) }
          format.html { redirect_to dashboard_path }
        end
      end
    end

    def show
      @entry = Entry.find(params[:id])
      render partial: "active_translate/entries/row", locals: { entry: @entry }
    end

    def verify
      Entry.find_by(key: params[:id]).update(verified: true)
      head :ok
    end

    def ignore
      Entry.find_by(key: params[:id]).update(ignored: true)
      head :ok
    end

    private

    def entry_params
      params.require(:entry).permit(:translated_text, :verified, :ignored)
    end
  end
end

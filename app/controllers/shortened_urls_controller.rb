class ShortenedUrlsController < ApplicationController
  before_action :authenticate_user!
  def new
    @shortened_url = ShortenedUrl.new
  end

  def create
     @shortened_url = current_user.shortened_urls.new(shortened_url_params)

    if @shortened_url.save
      redirect_to shortened_urls_path, notice: "Link criado com sucesso!"
    else
      flash.now[:alert] = @shortened_url.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @shortened_urls = current_user.shortened_urls
  end

  def show
    @shortened_url = ShortenedUrl.find_by(short_code: params[:id])
    if @shortened_url.nil?
    render plain: "Link não encontrado", status: :not_found
    elsif @shortened_url.user != current_user
      render plain: "Acesso negado", status: :forbidden
    else
      redirect_to @shortened_url.original_url, allow_other_host: true
    end
  end

  private

  def shortened_url_params
    params.require(:shortened_url).permit(:original_url)
  end
end

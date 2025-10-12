class RedirectsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def redirect
    @link = Link.find_by(short_code: params[:short_code])

    if @link
      @link.increment!(:clicks)
      redirect_to @link.original_url, allow_other_host: true
    else
      redirect_to root_path, alert: "Link não encontrado."
    end
  end
end

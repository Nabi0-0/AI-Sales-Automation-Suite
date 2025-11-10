class BlogsController < ApplicationController
  def new; end

  def create
    title = params[:title]
    details = params[:details]
    @article = AiBlogService.generate_article(title, details)
    render :new   # stay on the same page
  end
end

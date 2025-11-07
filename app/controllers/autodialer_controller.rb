require 'dotenv/load'

class AutodialerController < ApplicationController
  def index
    @calls = Call.all.order(created_at: :desc)
  end

  def make_call
    numbers = params[:numbers].split(',').map(&:strip)
    message = params[:message]

    numbers.each do |num|
      response = TwilioService.new.make_call(num, message)
      Call.create(phone_number: num, status: response[:status], sid: response[:sid])
    end

    redirect_to root_path, notice: "Calls initiated successfully!"
  rescue => e
    redirect_to root_path, alert: "Error: #{e.message}"
  end
end

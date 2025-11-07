class AutodialerController < ApplicationController
  def index
    @calls = Call.all
  end

  def create
    to_number = params[:phone_number]

    twilio_service = TwilioService.new
    call_sid = twilio_service.make_call(to_number)

    Call.create(to_number: to_number, sid: call_sid, status: 'initiated')

    flash[:notice] = "Call initiated to #{to_number}"
    redirect_to root_path
  rescue => e
    flash[:alert] = "Error: #{e.message}"
    redirect_to root_path
  end
end

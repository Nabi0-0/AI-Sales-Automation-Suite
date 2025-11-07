class AutodialerController < ApplicationController
  require 'twilio-ruby'

  def index
    @calls = Call.all
  end

  def make_call
    # Twilio credentials from .env
    account_sid = ENV["TWILIO_SID"]
    auth_token = ENV["TWILIO_AUTH_TOKEN"]
    from_number = ENV["TWILIO_PHONE_NUMBER"]
    to_number = params[:phone_number]

    client = Twilio::REST::Client.new(account_sid, auth_token)

    begin
      call = client.calls.create(
        from: from_number,
        to: to_number,
        url: ENV["TWILIO_DEFAULT_TWIML_URL"] || "http://demo.twilio.com/docs/voice.xml"
      )
      Call.create(phone_number: to_number, status: "initiated", duration: 0)
      flash[:notice] = "Call initiated to #{to_number}"
    rescue => e
      flash[:alert] = "Error: #{e.message}"
    end

    redirect_to autodialer_index_path
  end
end

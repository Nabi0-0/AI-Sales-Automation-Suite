require 'twilio-ruby'

class TwilioService
  def initialize
    @client = Twilio::REST::Client.new(
      ENV['TWILIO_ACCOUNT_SID'],
      ENV['TWILIO_AUTH_TOKEN']
    )
    @from_number = ENV['TWILIO_PHONE_NUMBER']
  end

  def make_call(to_number)
    call = @client.calls.create(
      from: @from_number,
      to: to_number,
      url: "#{ENV['NGROK_URL']}/voice_response"  # webhook for TwiML
    )
    call.sid
  end
end

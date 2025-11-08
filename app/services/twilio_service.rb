require 'twilio-ruby'

class TwilioService
  def initialize
    @client = Twilio::REST::Client.new(
      ENV['TWILIO_SID'],
      ENV['TWILIO_AUTH_TOKEN']
    )
    @from_number = ENV['TWILIO_PHONE_NUMBER']
  end

  def make_call(phone_number, message)
    call = @client.calls.create(
      from: @from_number,
      to: phone_number,
      twiml: "<Response><Say>#{message}</Say></Response>"
    )
    call.sid
  end
end

require 'twilio-ruby'

class TwilioService
  def initialize
    @client = Twilio::REST::Client.new(
      ENV['TWILIO_SID'],
      ENV['TWILIO_AUTH_TOKEN']
    )
    @from = ENV['TWILIO_PHONE_NUMBER']
  end

  def make_call(to, message)
    if ENV['TWILIO_SID'].nil? || ENV['TWILIO_AUTH_TOKEN'].nil?
      puts "[SIMULATION] Calling #{to}: #{message}"
      return { status: 'simulated', sid: SecureRandom.hex(10) }
    end

    call = @client.calls.create(
      to: to,
      from: @from,
      twiml: "<Response><Say>#{message}</Say></Response>"
    )

    { status: 'initiated', sid: call.sid }
  rescue => e
    { status: 'failed', sid: nil, error: e.message }
  end
end

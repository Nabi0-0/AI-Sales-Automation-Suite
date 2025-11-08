require 'twilio-ruby'

class AutodialerController < ApplicationController
  before_action :set_twilio_client

  def index
    @calls = Call.all.order(created_at: :desc)
  end

  def call
    numbers = params[:numbers].split(',').map(&:strip)
    message = params[:message]

    numbers.each do |number|
      begin
        call = @client.calls.create(
          from: ENV['TWILIO_PHONE_NUMBER'],
          to: number,
          twiml: "<Response><Say>#{message}</Say></Response>"
        )

        Call.create!(
          phone_number: number,
          sid: call.sid,
          status: 'initiated'
        )
      rescue => e
        Call.create!(
          phone_number: number,
          sid: 'error',
          status: "failed: #{e.message}"
        )
      end
    end

    redirect_to autodialer_index_path, notice: "Calls initiated successfully!"
  end

  private

  def set_twilio_client
    @client = Twilio::REST::Client.new(
      ENV['TWILIO_SID'],
      ENV['TWILIO_AUTH_TOKEN']
    )
  end
end

module Notifications

  def self.poll
    q = AWS::SQS.new.queues[$config['sqs_queue']]

    q.wait_time_seconds = 20

    q.poll do |message|
      begin
        json = JSON.parse message.body

        Notifications::Inbound.new json
      rescue JSON::ParserError
        log :info, "discarding malformed json message: #{message.body}"
      rescue Exception => e
        log :error, e
        log :error, e.backtrace
      end
    end
  end

end

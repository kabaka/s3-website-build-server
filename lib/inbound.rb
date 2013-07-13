module Notifications
  class Inbound

    def initialize json
      @json = json

      @local_path = File.join(
        'sites',
        @json['repository']['owner']['name'],
        @json['repository']['name']
      )

      notify 'update received'

      puts @json.inspect

      validate! and process!
    end

    def validate!
      Dir.exists? @local_path
    end

    def process!
      notify 'processing started'

      Dir.chdir @local_path

      puts Dir.pwd

      Dir.chdir __dir__

      notify 'processing finished'
    end

    def notify msg
      puts "#{name}: #{msg}"
    end


    def name
      @local_path
    end
  end
end


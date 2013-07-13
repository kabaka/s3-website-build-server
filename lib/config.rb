class Configuration
  def initialize file_name = 'config.yaml'
    @config = YAML::load_file(File.join(__dir__, '..', file_name))
  end

  def [] key
    @config.fetch key, nil
  end
end


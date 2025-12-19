require 'httparty'

class HotpepperClient
  include HTTParty
  base_uri 'https://webservice.recruit.co.jp/hotpepper'

  def initialize(api_key: ENV['HOTPEPPER_API_KEY'])
    @api_key = api_key
  end

  def search_by_lat_lng(lat:, lng:, range: 5, count: 30)
    query = {
      key: @api_key,
      lat: lat,
      lng: lng,
      range: range,
      format: 'json',
      count: count
    }
    res = self.class.get('/gourmet/v1/', query: query)
    if res.success?
      res.parsed_response.dig('results', 'shop') || []
    else
      []
    end
  end
end

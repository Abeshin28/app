class ShopsController < ApplicationController
  require 'httparty'
  require 'json'

  def index
    address = params[:address] || ""
    keyword = params[:keyword] || ""

    geo_url = "https://nominatim.openstreetmap.org/search"
    geo_response = HTTParty.get(geo_url, query: {
      q: address,
      format: "json",
      limit: 1
    },
    headers: {
    "User-Agent" => "MyGourmetApp/1.0"
    }
    )
    geo_data = JSON.parse(geo_response.body).first
    lat = geo_data ? geo_data["lat"].to_f : 35.681236
    lng = geo_data ? geo_data["lon"].to_f : 139.767125

    # HotPepper API検索
    hp_url = "https://webservice.recruit.co.jp/hotpepper/gourmet/v1/"
    response = HTTParty.get(hp_url, query: {
      key: ENV['HOTPEPPER_API_KEY'],
      lat: lat,
      lng: lng,
      range: 5,
      keyword: keyword,
      format: 'json'
    })

    json = response.parsed_response
    json = JSON.parse(json) if json.is_a?(String)

    shops = json.dig("results", "shop") || []

    @shops_json = shops.map do |s|
      {
        name: s["name"],
        lat: s["lat"].to_f,
        lng: s["lng"].to_f,
        address: s["address"],
        url: s.dig("urls","pc") || "#"
      }
    end

    @center = { lat: lat, lng: lng }

    @favorites_list = Favorite.pluck(:shop_name, :shop_address, :shop_lat, :shop_lng)
  end

  def setting
  end
end

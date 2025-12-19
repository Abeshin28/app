class FavoritesController < ApplicationController
  protect_from_forgery with: :exception

  # 一覧表示
  def index
    @favorites = Favorite.all
  end

  # お気に入り作成
  def create
    favorite = Favorite.find_or_initialize_by(
      shop_name: params[:shop_name],
      shop_address: params[:shop_address]
    )
    favorite.shop_url = params[:shop_url]
    favorite.shop_lat = params[:shop_lat]
    favorite.shop_lng = params[:shop_lng]
    favorite.save
    redirect_to favorites_path
  end

  # 削除
  def destroy
    favorite = Favorite.find(params[:id])
    favorite.destroy
    redirect_to favorites_path, notice: "お気に入りを削除しました"
  end
end

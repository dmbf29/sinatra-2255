require_relative "config/application"
require "sinatra"
require "sinatra/reloader"
require "sinatra/activerecord"

# / is the main page aka the root of my app
get "/" do
  # this my " controller" ->
  # load anything i need from the DB and give to the view
  # to pass ruby object to the view -> @instance_variable
  @restaurants = Restaurant.all
  # @view.display(restaurants)
  # show the index view
  erb :index
end

# params -> pass information from the view into our "controller"
# put the id in the Url
# :id -> JUST a placeholder that sinatra will know changes
get "/restaurants/:id" do
  # pull the id from the url
  id = params[:id]
  # as the DB for the restaurant with that id
  @restaurant = Restaurant.find(id)
  # render and html page with that restaurant
  erb :show
end

# post -> we are creating something
post '/restaurants' do
  # we are sending the form info here!
  name = params[:name]
  address = params[:address]
  @restaurant = Restaurant.new(name: name, address: address)
  @restaurant.save
  redirect "/restaurants/#{@restaurant.id}"
end

# get -> http verb
# /anna -> URL path in my app
get '/anna' do
  "Hello Anna"
end

require 'net/http'
require 'uri'
require 'json'
require 'open-uri'

def get_json path
	JSON.load Net::HTTP.get(URI.parse "https://tic80.com/json?fn=dir&path=#{path}").gsub(/\s/, '').gsub(/\,\]/, ']')
end

def delay
	[5, (rand / rand) / 10].min * 3
end

files = []

# get all carts
get_json("Play")["folders"].each do |folder|
	name = folder["name"]

	data = get_json "Play/#{name}"
	files.concat data['files']

	puts name
end

puts "Querying a total of #{files.length} carts"
puts "Latest cart is ID #{files.reduce(0) {|result, file| [result, file['id']].max}}"

# download all carts
files.shuffle.each do |file|
	
	puts file['name']
	download = URI.open("https://tic80.com/cart/#{file["hash"]}/#{file['filename']}")
	IO.copy_stream(download, "carts/#{file['id']}.tic")

	sleep delay
end

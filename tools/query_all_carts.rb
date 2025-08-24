require 'nokogiri'
require 'open-uri'

# get cart
first = ARGV[0].to_i
last  = ARGV[-1].to_i

(first..last).each do |id|
  puts id

  html = Nokogiri::HTML URI.open "https://tic80.com/play?cart=#{id}"

  # grab link
  link = html.css('html body div.container div div a')[1].attr 'href'

  # download cart
  download = URI.open "https://tic80.com#{link}"
  IO.copy_stream download, "carts/#{link.split('/')[-1]}"
	
  sleep rand
end

# Ruby Sinatra helpdesk app (build variant 2)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-helpdesk-123"

ITEMS = []

get "/helpdesks" do
  ITEMS.join("\n")
end

post "/helpdesks" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end

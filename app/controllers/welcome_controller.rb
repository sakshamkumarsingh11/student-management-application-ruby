class WelcomeController < ApplicationController 
#all controllers inherit from ApplicationController and this application conntroller inherits action controller which is a part of rails framework
 
#in controllers we call these methods as action

def index 
    @message = "Welcome to our application!"
  end
end
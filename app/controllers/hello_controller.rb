class HelloController < ApplicationController
  def index
    render plain: HelloWorldPrinter.call
  end
end

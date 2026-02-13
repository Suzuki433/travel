class UsersController < ApplicationController

def show
    @user = User.find(params[:id]) 
    @tweets = @user.tweets.where(category: @todouhuken)
end



end

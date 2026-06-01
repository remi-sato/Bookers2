class EventMailsController < ApplicationController

  def new
   @group = Group.find(params[:group_id])
  end

  def create
   @group = Group.find(params[:group_id])

   @group.users.each do |user|
    EventMailer.send_mail(
      user,
      params[:title],
      params[:body]
    ).deliver_now
   end

   @title = params[:title]
   @body = params[:body]

   render :complete
  end
end

class NotificationsController < ApplicationController
 before_action :require_login

 def update
   notification = current_user.notifications.find(params[:id])
   Notification.update(read: true)

   case notification.notifiable_type
   when "Book"
    redirect_to book_path(notification.notifiable)
   else
    redirect_to user_path(notification.notifiable.user)
   end
 end
end

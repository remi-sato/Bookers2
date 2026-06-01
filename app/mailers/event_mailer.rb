class EventMailer < ApplicationMailer

  def send_mail(user,title,body)
   @title = title
   @body = body

   mail(
    to: user.email_address,
    subject: @title
   )
  end

end

module SessionTestHelper
  def sign_in_as(user)
    Current.session = user.sessions.create!

    ActionDispatch::TestRequest.create.cookie_jar.tap do |cookie_jar|
      cookie_jar.signed[Session::COOKIE] = Current.session.id
      cookies[Session::COOKIE] = cookie_jar[Session::COOKIE]
    end
  end

  def sign_out
    Current.session&.destroy!
    cookies.delete(Session::COOKIE)
  end
end

ActiveSupport.on_load(:action_dispatch_integration_test) do
  include SessionTestHelper
end

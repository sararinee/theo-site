class HomeController < ApplicationController
  def index
    @theo = {
      name: "theo",
      mood: [ "sleepy", "hungry", "ready to go for walk!" ].sample
    }
    @favorites = [
      { title: "chicken sticks", description: "gets it before bed time! so happy!" },
      { title: "balls", description: "runs around with ball is his thing!" },
      { title: "walks time always be reminded", description: "5 pm on time theo love his routine" }
    ]
  end
  def about; end

  def treat
    flash[:notice] = "gave theo snack"
    redirect_to root_path
  end

  def mood
    @theo = {
      name: "Theo",
      mood: [ "want snack", "sleepy", "ready to go for walk!", "sulking" ].sample
    }
    if turbo_frame_request?
      render partial: "mood", locals: { mood: @theo[:mood] }, layout: false
    else
      render partial: "mood", locals: { mood: @theo[:mood] }, layout: true
    end
  end

  def overfeed
    flash[:alert] = " don't feed him too much! "
    redirect_to root_path
  end
end

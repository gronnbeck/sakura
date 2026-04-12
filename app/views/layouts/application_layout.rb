# frozen_string_literal: true

class Views::Layouts::ApplicationLayout < Views::Base
  include Phlex::Rails::Layout
  include Phlex::Rails::Helpers::ContentFor
  include Phlex::Rails::Helpers::CSRFMetaTags
  include Phlex::Rails::Helpers::CSPMetaTag
  include Phlex::Rails::Helpers::StyleSheetLinkTag
  include Phlex::Rails::Helpers::JavaScriptImportmapTags
  include Phlex::Rails::Helpers::ButtonTo
  include Phlex::Rails::Helpers::Flash

  def view_template(&block)
    doctype

    html do
      head do
        title { content_for(:title) || "Sakura" }
        meta name: "viewport", content: "width=device-width,initial-scale=1"
        meta name: "apple-mobile-web-app-capable", content: "yes"
        meta name: "mobile-web-app-capable", content: "yes"
        csrf_meta_tags
        csp_meta_tag

        link rel: "icon", href: "/icon.png", type: "image/png"
        link rel: "icon", href: "/icon.svg", type: "image/svg+xml"
        link rel: "apple-touch-icon", href: "/icon.png"

        stylesheet_link_tag :app, "data-turbo-track": "reload"
        javascript_importmap_tags
      end

      body do
        nav(class: "navbar") do
          div(class: "container navbar-inner") do
            a(href: "/", class: "navbar-brand") { "Sakura" }
            div(class: "navbar-auth") do
              if Current.session.present?
                span(class: "navbar-email") { Current.user.email_address }
                button_to "Sign out", session_path, method: :delete, class: "btn btn-small"
              else
                a(href: new_session_path, class: "btn btn-small") { "Sign in" }
              end
            end
          end
        end

        div(class: "container") do
          div(class: "main-card") do
            if flash[:notice].present?
              div(class: "flash flash-notice") { flash[:notice] }
            end

            if flash[:alert].present?
              div(class: "flash flash-alert") { flash[:alert] }
            end

            div(&block)
          end
        end
      end
    end
  end
end

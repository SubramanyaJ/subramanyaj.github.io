(require 'ox)
(require 'ox-publish)

(setq org-publish-project-alist
      '(("site"
         :base-directory "org/"
         :base-extension "org"
         :publishing-directory "docs/"
         :recursive t
         :publishing-function org-html-publish-to-html

         :author "Subramanya J"
         :email "subramanyajaradhya [at] gmail [dot] com"
         :creator "GNU Emacs 31.1 with Org mode 9.8.7"

         :with-title t
         :with-email t
         :with-creator t
         :html-head-extra
         "
<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">
<link rel=\"stylesheet\" type=\"text/css\" href=\"/assets/styles.css\">
         "
         :html-validation-link nil)

        ("assets"
         :base-directory "org/assets/"
         :base-extension ".*"
         :publishing-directory "docs/assets/"
         :recursive t
         :publishing-function org-publish-attachment)

        ("post-assets"
         :base-directory "org/posts/"
         :base-extension ".*"
         :publishing-directory "docs/posts/"
         :recursive t
         :publishing-function org-publish-attachment)

        ("website"
         :components ("site" "assets" "post-assets"))))

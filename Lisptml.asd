(defsystem "Lisptml"
  :version "0.0.1"
  :author "Caleb Cole"
  :license "MIT"
  :depends-on ("alexandria"
               "cl-json")
  :components ((:module "src"
                :components
                ((:file "main"))))
  :description ""
  :in-order-to ((test-op (test-op "Lisptml/tests"))))

(defsystem "Lisptml/tests"
  :author "Caleb Cole"
  :license "MIT"
  :depends-on ("Lisptml"
               "rove")
  :components ((:module "tests"
                :components
                ((:file "main"))))
  :description "Test system for Lisptml"
  :perform (test-op (op c) (symbol-call :rove :run c)))

(fn concat-files [paths]
  (let [out []]
    (each [_ path (ipairs paths)]
      (let [f (assert (io.open path "r"))
            content (f:read "*a")]
        (f:close)
        (table.insert out content)))
    (table.concat out "")))

(fn concat-to [paths out-path]
  (let [f (assert (io.open out-path "w"))]
    (f:write (concat-files paths))
    (f:close)))

(concat-to ["partial/head.html" "partial/body.html" "partial/post.html" "partial/foot.html"] "index.html")

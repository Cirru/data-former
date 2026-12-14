
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.button $ %{} 'FileEntry
      :defs $ {} $ 'comp-live-button
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-live-button (states text on-click)
            let
                cursor $ match (get states :cursor)
                  (:some raw)
                    match
                      try-decode-map-as raw $ List respo.schema/CoordKey
                      (:ok c) c
                      (:err _) ([])
                  (:none) ([])
                state $ match (get states :data)
                  (:some raw)
                    match
                      try-decode-map-as raw $ Map Tag Bool
                      (:ok s) s
                      (:err _)
                        {} $ :darken? false
                  (:none)
                    {} $ :darken? false
              button $ {}
                :style $ merge ui/button $ if
                  .unwrap-or (get state :darken?) false
                  {} $ :background-color $ hsl 0 0 94
                  {}
                :inner-text text
                :on-click $ fn (event d!)
                  hint-fn $ Fn respo.schema/RespoEvent
                    Fn Op $ -> Unit
                    -> Unit
                  on-click event d!
                  d! $ Op :states cursor $ assoc state :darken? true
                  browser/set-timeout!
                    fn ()
                      hint-fn $ Fn $ -> Unit
                      d! $ Op :states cursor $ assoc state :darken? false
                    , 400
                  , &unit
          :examples $ []
          :schema $ quote $ Fn respo.schema/States String
            Fn respo.schema/RespoEvent
              Fn Op $ -> Unit
              -> Unit
            -> respo.schema/Component
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.button
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp >> <> div button textarea span
            respo.comp.space :refer $ =<
            app.config :refer $ dev?
            js-ffi.browser :as browser
            app.schema :refer $ Op
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'CopyScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion CopyScalar String Number Bool Tag Symbol
          :examples $ []
          :schema $ quote UnionDef
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ :states store
                content $ :content store
                data $ :data store
              div
                {} $ :style $ merge ui/global ui/fullscreen ui/column
                div
                  {} $ :style $ merge ui/row-parted
                    {} $ :padding 8
                  span $ {}
                  div ({})
                    comp-live-button (>> states :run) |Run $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :data $ match (edn:parse content)
                        (:ok parsed) (format-edn-as-lisp parsed)
                        (:err msg) (str "|Parse error: " msg)
                    respo.comp.space/space-x 8
                    comp-live-button (>> states :copy) |Copy $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      let
                          copy-fn! $ js-cast copy! $ Fn String (-> Unit) (:features :js-ffi)
                        copy-fn! $ scalar-copy-text data
                      , &unit
                div
                  {} $ :style $ merge ui/flex ui/row
                  textarea $ {} (:value content) (:placeholder |Content)
                    :style $ merge (merge ui/flex ui/textarea)
                      {} $ :font-family ui/font-code
                    :on-input $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :content $ input-text e
                  textarea $ {}
                    :value $ scalar-copy-text data
                    :placeholder |data
                    :style $ merge (merge ui/flex ui/textarea)
                      {} $ :font-family ui/font-code
                    :on-input $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :data $ input-text e
                if dev?
                  Some $ reel.comp.reel/comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State Op Store)
            Fn reel.typed/Control $ -> Unit
            -> respo.schema/Component
            :features :js-ffi :state
        'format-edn-as-lisp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn format-edn-as-lisp (value)
            match value
              (:nil) |nil
              (:bool b) (to-string b)
              (:number n) (to-string n)
              (:string s) (to-lispy-string s)
              (:tag t) (str |: t)
              (:symbol s) s
              (:list xs)
                str "|("
                  join-string (map xs format-edn-as-lisp) "| "
                  , "|)"
              (:set xs)
                str |#{
                  join-string
                    map (.to-list xs) format-edn-as-lisp
                    , "| "
                  , |}
              (:map m)
                str |{
                  join-string
                    map (.to-list m)
                      fn (pair)
                        hint-fn $ Fn (Tuple EdnValue EdnValue) (-> String)
                        str
                          format-edn-as-lisp $ nth pair 0
                          , "| " $ format-edn-as-lisp $ nth pair 1
                    , "|, "
                  , |}
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> String)
        'input-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn input-text (event)
            let
                value $ :value event
              if (js-nullish? value) | $ match (try-decode-map-as value String)
                (:ok text) text
                (:err _) |
          :examples $ []
          :schema $ quote $ Fn respo.schema/RespoEvent (-> String) (:features :js-ffi) (:open :decode)
        'scalar-copy-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn scalar-copy-text (value)
            match
              try-decode-map-as value $ Option app.schema/DataValue
              (:ok opt)
                match opt
                  (:none) |
                  (:some scalar)
                    match scalar
                      (String text) text
                      (Number number) (to-string number)
                      (Bool flag) (to-string flag)
                      (Tag tag) (to-string tag)
                      (Symbol symbol) (to-string symbol)
              (:err _)
                match (try-decode-map-as value Nil)
                  (:ok _) |
                  (:err _)
                    match (try-decode-map-as value app.comp.container/CopyScalar)
                      (:ok scalar)
                        match scalar
                          (String text) text
                          (Number number) (to-string number)
                          (Bool flag) (to-string flag)
                          (Tag tag) (to-string tag)
                          (Symbol symbol) (to-string symbol)
                      (:err _message) (raise "|Only scalar data can be copied")
          :examples $ []
          :schema $ quote $ Fn T (-> String) (:generics T) (:open :decode)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp >> <> div button textarea span
            app.config :refer $ dev?
            |copy-text-to-clipboard :default copy!
            app.comp.button :refer $ comp-live-button
            app.schema :refer $ Op Store
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'cdn? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def cdn? (detect-cdn?)
          :examples $ []
          :schema $ quote Bool
        'detect-cdn? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn detect-cdn? ()
            hint-fn $ Fn (-> Bool) (:features :js-ffi)
            cond
                calcit.js/exists? js/window
                , false
              (calcit.js/exists? js/process)
                = |true $
                  get-env |cdn
                  , .unwrap-or |false
              true false
          :examples $ []
          :schema $ quote $ Fn (-> Bool) (:features :io :js-ffi)
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |http://cdn.tiye.me/data-former/) (:cdn-folder |tiye.me:cdn/data-former) (:title "|Data former") (:icon |http://cdn.tiye.me/logo/cirru.png) (:storage-key |data-former) (:upload-folder |tiye.me:repo/Cirru/data-former/)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel
            reel.typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :examples $ []
          :schema $ quote $ Ref (reel.typed/State schema/Op schema/Store) (:open :cache)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control control) (reel.typed/apply-control updater @*reel control)
              (app.schema/Op action)
                reel.typed/record-op updater @*reel action (generate-id!) (js-ffi.shared/now-ms)
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            let
                raw $ browser/storage-get-or
                    get config/site :storage-key
                    , .unwrap-or |data-former
                  , |
              when (not= raw |)
                let
                    restored $ schema/restore-store-text raw
                  dispatch! $ schema/Op :hydrate-storage restored
            render-app!
            add-watch! *reel :changes $ fn (r p) (render-app!)
            browser/add-event-listener! |beforeunload $ fn (event) (persist-storage!)
            browser/set-interval!
              fn () $ persist-storage!
              , 60000
            println "|App started."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            respo-browser/narrow-element $
              browser/query-selector |.app
              , .unwrap
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            browser/storage-set!
              .unwrap-or (get config/site :storage-key) |data-former
              format-cirru-edn $ :store @*reel
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (remove-watch! *reel :changes) (clear-cache!)
                add-watch! *reel :changes $ fn (reel prev) (render-app!)
                reset! *reel $ reel.typed/refresh updater @*reel schema/store
                let
                    show-hud! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  show-hud! |ok~ |Ok
              let
                  show-hud-err! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                show-hud-err! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel $ fn (control)
                hint-fn $ Fn reel.typed/Control $ -> Unit
                dispatch! control
              fn (op)
                hint-fn $ Fn schema/Op $ -> Unit
                dispatch! op
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache! realize-ssr!
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            cljs.reader :refer $ read-string
            app.config :as config
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            js-ffi.browser :as browser
            respo.ffi.browser :as respo-browser
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'DataValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion DataValue Bool Number String Tag Symbol
          :examples $ []
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map Tag Bool)
            :content String
            :data String
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'PersistedStore $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct PersistedStore
            :states $ Map respo.schema/CoordKey $ Map Tag Bool
            :content String
            :data $ Option app.schema/DataValue
          :examples $ []
          :schema $ quote StructDef
        'ResolvedOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ResolvedOp app.schema/Op reel.typed/Control
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey respo.schema/StateValue
            :content String
            :data $ Option DataValue
          :examples $ []
          :schema $ quote StructDef
        'persisted->store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persisted->store (persisted)
            Store :states
              filter-map-kv (:states persisted)
                fn (k v)
                  hint-fn $ Fn respo.schema/CoordKey (Map Tag Bool)
                    -> $ MapEntryDecision respo.schema/CoordKey respo.schema/StateValue
                  MapEntryDecision :keep k $ respo.schema/state-value v
              , :content (:content persisted) :data $ :data persisted
          :examples $ []
          :schema $ quote $ Fn PersistedStore (-> Store)
        'restore-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn restore-store (data)
            match (try-struct->map data)
              (:some fields)
                struct-match data (Store checked checked)
                  _ other $ persisted->store $ decode-map-as fields (quote app.schema/PersistedStore)
              (:none)
                persisted->store $ decode-map-as data $ quote app.schema/PersistedStore
          :examples $ []
          :schema $ quote $ Fn T (-> Store) (:generics T) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-map-and-store-roundtrip)
            :code $ quote $ let
                legacy $ {}
                  :states $ {} $ 7
                    {} $ :data false
                  :content "|saved 🐈"
                  :data $ Some 42
                saved $ restore-store legacy
                roundtrip $ restore-store-text $ format-cirru-edn saved
                bad? $ ref false
              assert= saved roundtrip
              assert= (:data saved) (Some 42)
              assert= (:states saved)
                {} $ 7 $ respo.schema/state-value
                  {} $ :data false
              assert=
                identical? saved $ restore-store saved
                , true
              try
                restore-store $ {}
                  :states $ {}
                  :content 42
                  :data None
                fn (error) (reset! bad? true)
              assert= @bad? true
        'restore-store-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn restore-store-text (raw)
            let
                normalized $ .replace (.replace raw "|%{} (quote Store)" "|%{} (quote PersistedStore)") "|%{} 'Store" "|%{} 'PersistedStore"
              match (try-parse-cirru-edn-as normalized app.schema/PersistedStore)
                (:ok persisted) (persisted->store persisted)
                (:err msg)
                  raise $ str "|Expected Data Former Store: " msg
          :examples $ []
          :schema $ quote $ Fn String (-> Store) (:open :decode)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :states ({}) :content | :data None
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ respo.cursor/update-state-map (:states store) cursor s
              (:content data) (assoc store :content data)
              (:data data)
                assoc store :data $ Some data
              (:hydrate-storage data) data
          :examples $ []
          :schema $ quote $ Fn Store Op String Number (-> Store)
          :tests $ [] $ %{} 'TestEntry (:name |nominal-store-operations)
            :code $ quote $ let
                initial $ Store :states ({}) :content | :data None
                content-store $ updater initial (Op :content |hello) |content-op 1
                data-store $ updater content-store (Op :data |formatted) |data-op 2
                hydrated $ Store :states ({}) :content |restored :data $ Some 42
              assert= (assoc initial :content |hello) content-store
              assert=
                assoc content-store :data $ Some |formatted
                , data-store
              assert= hydrated $ updater data-store (Op :hydrate-storage hydrated) |hydrate-op 3
              let
                  initial-states $ {} $ :sibling (respo.schema/state-value |kept)
                  state-store $ assoc initial :states initial-states
                  patch $ {} $ :open true
                  p0 $ []
                  p1 $ [] :panel
                  p2 $ [] :panel 2
                assert= (respo.cursor/update-state-map initial-states p0 patch)
                  :states $ updater state-store (Op :states p0 patch) |states-op 4
                assert= (respo.cursor/update-state-map initial-states p1 patch)
                  :states $ updater state-store (Op :states p1 patch) |states-op 5
                assert= (respo.cursor/update-state-map initial-states p2 patch)
                  :states $ updater state-store (Op :states p2 patch) |states-op 6
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require
            respo.cursor :refer $ update-states
            app.schema :refer $ Op Store

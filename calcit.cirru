
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.button $ %{} 'FileEntry
      :defs $ {} $ 'comp-live-button
        %{} 'CodeEntry
          :code $ quote $ defcomp comp-live-button (states text on-click)
            let
                bound-states $ bind-states-op states $ fn (cursor value)
                  fn-type $ Fn (List respo.schema/CoordKey) (Map Tag Bool) (-> Op) (:features :state)
                  Op :states cursor value
                slot $ use-state bound-states (Map Tag Bool)
                  {} $ :darken? false
                state $ .get slot
              button $ {}
                :style $ merge ui/button $ if
                  .unwrap-or (get state :darken?) false
                  {} $ :background-color $ hsl 0 0 94
                  {}
                :inner-text text
                :on-click $ fn (event d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :js-ffi :state
                  on-click event d!
                  .set! slot (assoc state :darken? true) d!
                  browser/set-timeout!
                    fn ()
                      fn-type $ Fn (-> Unit) (:features :io :state)
                      .set! slot (assoc state :darken? false) d!
                    , 400
                  , &unit
          :schema $ quote $ Fn respo.schema/States String
            Fn respo.schema/RespoEvent
              Fn Op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :js-ffi :state
            -> respo.schema/Component
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.button $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp >> <> div button textarea span
          respo.comp.space :refer $ =<
          app.config :refer $ dev?
          js-ffi.browser :as browser
          app.schema :refer $ Op
          respo.hooks :refer $ bind-states-op use-state
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'CopyScalar $ %{} 'CodeEntry
          :code $ quote $ defunion CopyScalar String Number Bool Tag Symbol
          :schema $ quote UnionDef
        'comp-container $ %{} 'CodeEntry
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
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :js-ffi :state
                      d! $ Op :data $ match (edn:parse content)
                        (:ok parsed) (format-edn-as-lisp parsed)
                        (:err msg) (str "|Parse error: " msg)
                    respo.comp.space/space-x 8
                    comp-live-button (>> states :copy) |Copy $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :js-ffi :state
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
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :content $ input-text e
                  textarea $ {}
                    :value $ scalar-copy-text data
                    :placeholder |data
                    :style $ merge (merge ui/flex ui/textarea)
                      {} $ :font-family ui/font-code
                    :on-input $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :data $ input-text e
                if dev?
                  Some $ reel.comp.reel/comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :schema $ quote $ Fn (reel.typed/State Op Store)
            Fn reel.typed/Control $ -> Unit
            -> respo.schema/Component
            :features :io :js-ffi :state
        'format-edn-as-lisp $ %{} 'CodeEntry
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
                        fn-type $ Fn (Tuple EdnValue EdnValue) (-> String)
                        str
                          format-edn-as-lisp $ nth pair 0
                          , "| " $ format-edn-as-lisp $ nth pair 1
                    , "|, "
                  , |}
          :schema $ quote $ Fn EdnValue (-> String)
        'input-text $ %{} 'CodeEntry
          :code $ quote $ defn input-text (event)
            let
                value $ :value event
              if (js-nullish? value) | $ match (try-decode-map-as value String)
                (:ok text) text
                (:err _) |
          :schema $ quote $ Fn respo.schema/RespoEvent (-> String) (:features :js-ffi) (:open :decode)
        'scalar-copy-text $ %{} 'CodeEntry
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
                match (try-decode-map-as value Unit)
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
          :schema $ quote $ Fn T (-> String) (:generics T) (:open :decode)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp >> <> div button textarea span
          app.config :refer $ dev?
          |copy-text-to-clipboard :default copy!
          app.comp.button :refer $ comp-live-button
          app.schema :refer $ Op Store
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'cdn? $ %{} 'CodeEntry
          :code $ quote $ def cdn? (detect-cdn?)
          :schema $ quote Bool
        'detect-cdn? $ %{} 'CodeEntry
          :code $ quote $ defn detect-cdn? ()
            fn-type $ Fn (-> Bool) (:features :js-ffi)
            cond
                calcit.js/exists? js/window
                , false
              (calcit.js/exists? js/process)
                = |true $
                  get-env |cdn
                  , .unwrap-or |false
              true false
          :schema $ quote $ Fn (-> Bool) (:features :io :js-ffi)
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |http://cdn.tiye.me/data-former/) (:cdn-folder |tiye.me:cdn/data-former) (:title "|Data former") (:icon |http://cdn.tiye.me/logo/cirru.png) (:storage-key |data-former) (:upload-folder |tiye.me:repo/Cirru/data-former/)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel
            reel.typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :schema $ quote $ Ref (reel.typed/State schema/Op schema/Store)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control control) (reel.typed/apply-control updater @*reel control)
              (app.schema/Op action)
                reel.typed/record-op updater @*reel action (generate-id!) (js-ffi.shared/now-ms)
            render-app!
            , &unit
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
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
            browser/add-event-listener! |beforeunload $ fn (event) (persist-storage!)
            browser/set-interval!
              fn () $ persist-storage!
              , 60000
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            respo-browser/narrow-element $
              browser/query-selector |.app
              , .unwrap
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            browser/storage-set!
              .unwrap-or (get config/site :storage-key) |data-former
              format-cirru-edn $ :store @*reel
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ reel.typed/refresh updater @*reel schema/store
                render-app!
                let
                    show-hud! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  show-hud! |ok~ |Ok
              let
                  show-hud-err! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                show-hud-err! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel $ fn (control)
                fn-type $ Fn reel.typed/Control $ -> Unit
                dispatch! control
              fn (op)
                fn-type $ Fn schema/Op (-> Unit) (:features :io :state)
                dispatch! op
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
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
        'DataValue $ %{} 'CodeEntry
          :code $ quote $ defunion DataValue Bool Number String Tag Symbol
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map Tag Bool)
            :content String
            :data String
            :hydrate-storage app.schema/Store
          :schema $ quote EnumDef
        'PersistedStore $ %{} 'CodeEntry
          :code $ quote $ defstruct PersistedStore
            :states $ Map respo.schema/CoordKey $ Map Tag Bool
            :content String
            :data $ Option app.schema/DataValue
          :schema $ quote StructDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp app.schema/Op reel.typed/Control
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey respo.schema/StateValue
            :content String
            :data $ Option DataValue
          :schema $ quote StructDef
        'persisted->store $ %{} 'CodeEntry
          :code $ quote $ defn persisted->store (persisted)
            Store :states
              filter-map-kv (:states persisted)
                fn (k v)
                  fn-type $ Fn respo.schema/CoordKey (Map Tag Bool)
                    -> $ MapEntryDecision respo.schema/CoordKey respo.schema/StateValue
                  MapEntryDecision :keep k $ respo.schema/state-value v
              , :content (:content persisted) :data $ :data persisted
          :schema $ quote $ Fn PersistedStore (-> Store)
        'restore-store $ %{} 'CodeEntry
          :code $ quote $ defn restore-store (data)
            match (try-struct->map data)
              (:some fields)
                struct-match data (Store checked checked)
                  _ other $ persisted->store $ decode-map-as fields (quote app.schema/PersistedStore)
              (:none)
                persisted->store $ decode-map-as data $ quote app.schema/PersistedStore
          :schema $ quote $ Fn T (-> Store) (:generics T) (:open :decode)
          :tests $ []
            %{} 'TestEntry (:name |legacy-map-and-store-roundtrip)
              :code $ quote $ let
                  legacy $ {}
                    :states $ {} $ 7
                      {} $ :data false
                    :content "|saved 🐈"
                    :data $ Some 42
                  saved $ restore-store legacy
                  roundtrip $ restore-store-text $ format-cirru-edn saved
                assert= saved roundtrip
                assert= (:data saved) (Some 42)
                assert= (:states saved)
                  {} $ 7 $ respo.schema/state-value
                    {} $ :data false
                assert=
                  identical? saved $ restore-store saved
                  , true
            %{} 'TestEntry (:expect-trap true) (:name |rejects-invalid-content-type)
              :code $ quote $ restore-store
                {}
                  :states $ {}
                  :content 42
                  :data None
        'restore-store-text $ %{} 'CodeEntry
          :code $ quote $ defn restore-store-text (raw)
            let
                normalized $ .replace (.replace raw "|%{} (quote Store)" "|%{} (quote PersistedStore)") "|%{} 'Store" "|%{} 'PersistedStore"
              match (try-parse-cirru-edn-as normalized app.schema/PersistedStore)
                (:ok persisted) (persisted->store persisted)
                (:err msg)
                  raise $ str "|Expected Data Former Store: " msg
          :schema $ quote $ Fn String (-> Store) (:open :decode)
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states ({}) :content | :data None
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ respo.cursor/update-state-map (:states store) cursor s
              (:content data) (assoc store :content data)
              (:data data)
                assoc store :data $ Some data
              (:hydrate-storage data) data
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
                  p0 $ assert-type ([]) (List respo.schema/CoordKey)
                  p1 $ [] :panel
                  p2 $ decode-map-as ([] :panel 2) (List respo.schema/CoordKey)
                assert= (respo.cursor/update-state-map initial-states p0 patch)
                  :states $ updater state-store (Op :states p0 patch) |states-op 4
                assert= (respo.cursor/update-state-map initial-states p1 patch)
                  :states $ updater state-store (Op :states p1 patch) |states-op 5
                assert= (respo.cursor/update-state-map initial-states p2 patch)
                  :states $ updater state-store (Op :states p2 patch) |states-op 6
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.cursor :refer $ update-states
          app.schema :refer $ Op Store

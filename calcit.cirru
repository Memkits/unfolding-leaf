
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |unfolding-leaf
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'unfolding-leaf.main/main!) (:mode :js) (:reload-fn 'unfolding-leaf.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'unfolding-leaf.schema/Op
  :files $ {}
    'unfolding-leaf.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel)
            let
                store $ :store reel
                leaf $ .unwrap $ get store :leaf
              div ({})
                comp-leaf leaf $ [] :leaf
          :examples $ []
          :schema $ quote $ Fn
            reel.typed/State unfolding-leaf.schema/Op $ Map Tag $ Map Tag unfolding-leaf.schema/LeafField
            -> respo.schema/Component
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.comp.container
          :require
            hsl.core :refer $ hsl
            respo.core :refer $ defcomp cursor-> div span <>
            respo.comp.inspect :refer $ comp-inspect
            unfolding-leaf.comp.leaf :refer $ comp-leaf
    'unfolding-leaf.comp.leaf $ %{} 'FileEntry
      :defs $ {}
        'comp-leaf $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-leaf (leaf path)
            comp-node
              decode-map-as (dissoc leaf :id) 'unfolding-leaf.schema/LeafView
              , path
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) (List unfolding-leaf.schema/PathKey) (-> respo.schema/Component) (:generics V)
        'comp-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-node (leaf path)
            let
                leaf-text $ .unwrap-or (:text leaf) |
              div
                {} $ :style style-leaf
                div ({})
                  input $ {} (:value leaf-text)
                    :on $ {} $ :input (handle-input path)
                    :style $ style-input leaf-text
                div
                  {} $ :style style-list
                  list-> ({})
                    ->
                      .unwrap-or (:children leaf) ({})
                      .to-list
                      .map $ fn (entry)
                        let[] (key child) entry $ [] key $ comp-node child
                          conj path :children $ .unwrap $ :id child
                  div
                    {} $ :style style-toolbar
                    button $ {} (:inner-text |add) (:style style-button)
                      :on $ {} $ :click (handle-add path)
                    if
                      > (.len path) 1
                      Some $ button $ {} (:inner-text |rm) (:style style-button)
                        :on $ {} $ :click (handle-rm path)
                      , None
          :examples $ []
          :schema $ quote $ Fn unfolding-leaf.schema/LeafView (List unfolding-leaf.schema/PathKey) (-> respo.schema/Component)
        'handle-add $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn handle-add (path)
            fn (e d!)
              d! $ Op :leaf/add path
              , &unit
          :examples $ []
          :schema $ quote $ Fn (List unfolding-leaf.schema/PathKey)
            -> $ Fn respo.schema/RespoEvent
              Fn Op $ -> Unit
              -> Unit
        'handle-input $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn handle-input (path)
            fn (e d!)
              d! $ Op :leaf/set-text path $ decode-map-as (:value e) 'String
              , &unit
          :examples $ []
          :schema $ quote $ Fn (List unfolding-leaf.schema/PathKey)
            -> $ Fn respo.schema/RespoEvent
              Fn Op $ -> Unit
              -> Unit
        'handle-rm $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn handle-rm (path)
            fn (e d!)
              d! $ Op :leaf/rm path
              , &unit
          :examples $ []
          :schema $ quote $ Fn (List unfolding-leaf.schema/PathKey)
            -> $ Fn respo.schema/RespoEvent
              Fn Op $ -> Unit
              -> Unit
        'style-button $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-button
            {} (:outline |none) (:border |none)
              :color $ hsl 0 0 90
              :background-color $ hsl 0 0 100
              :font-size |10px
              :line-height 1
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-input $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style-input (text)
            {} (:font-size |14px) (:line-height 1.6) (:padding "|0 8px") (:border |none) (:outline |none) (:text-align |left)
              :background-color $ if (= text |) (hsl 0 80 96) (hsl 200 80 100)
              :color $ hsl 0 0 60
              :font-family |Verdana
              :width $ &max 80 $ + 16 (meature-width text |16px |Verdana)
          :examples $ []
          :schema $ quote $ Fn String
            -> $ Map Tag respo-ui.schema/StyleValue
        'style-leaf $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-leaf
            {} (:display |flex) (:align-items |center)
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-list
            {} (:display |flex) (:flex-direction |column) (:align-items |flex-start)
              :border-color $ hsl 200 70 80
              :border-style |solid
              :border-width "|0 0 0 1px"
              :margin "|0px 0"
              :border-radius |16px
              :padding "|8px 0 0px 8px"
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-toolbar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-toolbar
            {} $ :padding "|0 8px"
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.comp.leaf
          :require
            respo.core :refer $ defcomp list-> div span input button
            respo-ui.core :refer $ hsl
            unfolding-leaf.schema :refer $ Op
            unfolding-leaf.util.width :refer $ meature-width
    'unfolding-leaf.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel (typed-reel/new-reel schema/store)
          :examples $ []
          :schema $ quote $ Ref
            reel.typed/State schema/Op $ Map Tag $ Map Tag schema/LeafField
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            reset! *reel $ typed-reel/record-op updater @*reel op (generate-id!) (host/now-ms)
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (render-app!) (println "|App started.")
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            let
                document-host $ js-cast js/document 'respo.dom/DomDocument
              document-host .query-selector |.app
          :examples $ []
          :schema $ quote $ Fn
            -> $ JsNullish respo.dom/DomElement
            :features :js-ffi
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () (clear-cache!)
            reset! *reel $ typed-reel/refresh updater @*reel schema/store
            render-app!
            println "|Code updated."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (mount-target) (comp-container @*reel) dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.main
          :require
            respo.core :refer $ render! clear-cache!
            unfolding-leaf.comp.container :refer $ comp-container
            unfolding-leaf.updater :refer $ updater
            unfolding-leaf.schema :as schema
            reel.typed :as typed-reel
            js-ffi.shared :as host
    'unfolding-leaf.schema $ %{} 'FileEntry
      :defs $ {}
        'LeafField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion LeafField String
            Map String $ Map Tag unfolding-leaf.schema/LeafField
          :examples $ []
          :schema $ quote UnionDef
        'LeafView $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct LeafView
            :id $ Option String
            :text $ Option String
            :children $ Option $ Map String unfolding-leaf.schema/LeafView
          :examples $ []
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :leaf/add $ List unfolding-leaf.schema/PathKey
            :leaf/text $ List unfolding-leaf.schema/TextOperand
            :leaf/set-text (List unfolding-leaf.schema/PathKey) String
            :leaf/rm $ List unfolding-leaf.schema/PathKey
          :examples $ []
          :schema $ quote EnumDef
        'PathKey $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion PathKey Tag String
          :examples $ []
          :schema $ quote UnionDef
        'TextOperand $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion TextOperand (List unfolding-leaf.schema/PathKey) String
          :examples $ []
          :schema $ quote UnionDef
        'leaf $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def leaf
            decode-map-as
              {} (:text |)
                :children $ {}
              Map Tag unfolding-leaf.schema/LeafField
          :examples $ []
          :schema $ quote $ Map Tag LeafField
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            {} $ :leaf leaf
          :examples $ []
          :schema $ quote $ Map Tag (Map Tag LeafField)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.schema
    'unfolding-leaf.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (db op op-id op-time)
            match op
              (:leaf/add d) (leaf/add db d op-id op-time)
              (:leaf/text d)
                match
                  .unwrap $ first d
                  (List path)
                    match
                      .unwrap $ last d
                      (String value) (leaf/text db path value)
                      _ $ raise "||Expected text at the end of :leaf/text\""
                  _ $ raise "||Expected a path at the start of :leaf/text\""
              (:leaf/set-text path value) (leaf/text db path value)
              (:leaf/rm d) (leaf/rm db d op-id op-time)
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ Map Tag unfolding-leaf.schema/LeafField
            , Op String Number
              -> $ Map Tag $ Map Tag unfolding-leaf.schema/LeafField
          :tests $ [] $ %{} 'TestEntry (:name |nominal-leaf-operations)
            :code $ quote $ let
                initial $ {} $ :leaf
                  {} (:text |)
                    :children $ {}
                child-path $ [] :leaf :children |child
                added $ updater initial
                  Op :leaf/add $ [] :leaf
                  , |child 0
                expected-added $ {} $ :leaf
                  {} (:text |)
                    :children $ {} $ |child
                      {} (:id |child) (:text |)
                        :children $ {}
                renamed $ updater added
                  Op :leaf/text $ [] child-path |hello
                  , |text-op 1
                removed $ updater renamed (Op :leaf/rm child-path) |remove-op 2
              assert= expected-added added
              assert= (leaf/text expected-added child-path |hello) renamed
              assert= initial removed
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.updater
          :require (unfolding-leaf.updater.leaf :as leaf)
            unfolding-leaf.schema :refer $ Op
    'unfolding-leaf.updater.leaf $ %{} 'FileEntry
      :defs $ {}
        'add $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn add (db op-data op-id op-time)
            let
                new-leaf $ assoc schema/leaf :id op-id
              update-db-leaf db op-data $ fn (leaf)
                let
                    children $ match (get leaf :children)
                      (:some field)
                        match field
                          (String _s) ({})
                          (Map m) m
                      (:none) ({})
                  assoc leaf :children $ assoc children op-id new-leaf
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ Map Tag schema/LeafField
            List schema/PathKey
            , String Number
              -> $ Map Tag $ Map Tag schema/LeafField
        'dissoc-leaf-in $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dissoc-leaf-in (leaf steps)
            match (first steps)
              (:some step)
                match step
                  (Tag k)
                    if (= k :children)
                      let
                          rest-steps $ rest steps
                        match (first rest-steps)
                          (:some id-step)
                            match id-step
                              (String child-id)
                                let
                                    more-steps $ rest rest-steps
                                  match (get leaf :children)
                                    (:some field)
                                      match field
                                        (String _s) leaf
                                        (Map children)
                                          if (empty? more-steps)
                                            assoc leaf :children $ dissoc children child-id
                                            match (get children child-id)
                                              (:some child-leaf)
                                                assoc leaf :children $ assoc children child-id $ dissoc-leaf-in child-leaf more-steps
                                              (:none) leaf
                                    (:none) leaf
                              (Tag _t) leaf
                          (:none) leaf
                      , leaf
                  (String _s) leaf
              (:none) leaf
          :examples $ []
          :schema $ quote $ Fn (Map Tag schema/LeafField) (List schema/PathKey)
            -> $ Map Tag schema/LeafField
        'rm $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rm (db op-data op-id op-time)
            match (first op-data)
              (:some root-step)
                match root-step
                  (Tag root-key)
                    let
                        rest-steps $ rest op-data
                      if (empty? rest-steps) (dissoc db root-key)
                        match (get db root-key)
                          (:some root-leaf)
                            assoc db root-key $ dissoc-leaf-in root-leaf rest-steps
                          (:none) db
                  (String _s) db
              (:none) db
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ Map Tag schema/LeafField
            List schema/PathKey
            , String Number
              -> $ Map Tag $ Map Tag schema/LeafField
        'text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn text (db path value)
            update-db-leaf db path $ fn (leaf) (assoc leaf :text value)
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ Map Tag schema/LeafField
            List schema/PathKey
            , String
              -> $ Map Tag $ Map Tag schema/LeafField
        'update-db-leaf $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn update-db-leaf (db path f)
            match (first path)
              (:some root-step)
                match root-step
                  (Tag root-key)
                    match (get db root-key)
                      (:some root-leaf)
                        assoc db root-key $ update-leaf-in root-leaf (rest path) f
                      (:none) db
                  (String _s) db
              (:none) db
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ Map Tag schema/LeafField
            List schema/PathKey
            Fn (Map Tag schema/LeafField)
              -> $ Map Tag schema/LeafField
            -> $ Map Tag $ Map Tag schema/LeafField
        'update-leaf-in $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn update-leaf-in (leaf steps f)
            if (empty? steps) (f leaf)
              match (first steps)
                (:some step)
                  match step
                    (Tag k)
                      if (= k :children)
                        let
                            rest-steps $ rest steps
                          match (first rest-steps)
                            (:some id-step)
                              match id-step
                                (String child-id)
                                  match (get leaf :children)
                                    (:some field)
                                      match field
                                        (String _s) leaf
                                        (Map children)
                                          match (get children child-id)
                                            (:some child-leaf)
                                              assoc leaf :children $ assoc children child-id $ update-leaf-in child-leaf (rest rest-steps) f
                                            (:none) leaf
                                    (:none) leaf
                                (Tag _t) leaf
                            (:none) leaf
                        , leaf
                    (String _s) leaf
                (:none) leaf
          :examples $ []
          :schema $ quote $ Fn (Map Tag schema/LeafField) (List schema/PathKey)
            Fn (Map Tag schema/LeafField)
              -> $ Map Tag schema/LeafField
            -> $ Map Tag schema/LeafField
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.updater.leaf
          :require $ unfolding-leaf.schema :as schema
    'unfolding-leaf.util.width $ %{} 'FileEntry
      :defs $ {} $ 'meature-width
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn meature-width (text font-size font-family)
            * 8 $ .len text
          :examples $ []
          :schema $ quote $ Fn String String String (-> Number)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns unfolding-leaf.util.width

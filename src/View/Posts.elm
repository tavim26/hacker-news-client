module View.Posts exposing (..)

import Html exposing (Html, a, div, input, label, option, select, table, td, text, th, tr)
import Html.Attributes exposing (checked, class, href, id, selected, type_, value)
import Html.Events exposing (onCheck, onInput)


{-| Show posts as a HTML [table](https://developer.mozilla.org/en-US/docs/Web/HTML/Element/table)

Relevant local functions:

  - Util.Time.formatDate
  - Util.Time.formatTime
  - Util.Time.formatDuration (once implemented)
  - Util.Time.durationBetween (once implemented)

Relevant library functions:

  - [Html.table](https://package.elm-lang.org/packages/elm/html/latest/Html#table)
  - [Html.tr](https://package.elm-lang.org/packages/elm/html/latest/Html#tr)
  - [Html.th](https://package.elm-lang.org/packages/elm/html/latest/Html#th)
  - [Html.td](https://package.elm-lang.org/packages/elm/html/latest/Html#td)

-}
postTable : PostsConfig -> Time.Posix -> List Post -> Html Msg
postTable config now posts =
    let
        headerRow =
            [ "Score", "Title", "Type", "Posted", "Link" ]
                |> List.map (\name -> th [] [ text name ])
                |> tr []
    in
    table []
        (headerRow :: List.map (postRow now) (filterPosts config posts))


postRow : Time.Posix -> Post -> Html Msg
postRow now post =
    tr []
        [ td [ class "post-score" ] [ text (String.fromInt post.score) ]
        , td [ class "post-title" ] [ text post.title ]
        , td [ class "post-type" ] [ text post.type_ ]
        , td [ class "post-time" ] [ text (postedTime now post.time) ]
        , td [ class "post-url" ] (postLink post.url)
        ]


postedTime : Time.Posix -> Time.Posix -> String
postedTime now posted =
    let
        relative =
            Util.Time.durationBetween posted now
                |> Maybe.map (\duration -> " (" ++ Util.Time.formatDuration duration ++ ")")
                |> Maybe.withDefault ""
    in
    Util.Time.formatTime Time.utc posted ++ relative


postLink : Maybe String -> List (Html Msg)
postLink maybeUrl =
    maybeUrl
        |> Maybe.map (\url -> [ a [ href url ] [ text url ] ])
        |> Maybe.withDefault []


postsConfigView : PostsConfig -> Html Msg
postsConfigView config =
    div []
        [ label []
            [ text "Posts per page: "
            , select
                [ id "select-posts-per-page"
                , onInput (String.toInt >> Maybe.withDefault config.postsToShow >> ChangePostsToShow >> ConfigChanged)
                ]
                (List.map (postsPerPageOption config.postsToShow) [ 10, 25, 50 ])
            ]
        , label []
            [ text "Sort by: "
            , select
                [ id "select-sort-by"
                , onInput (sortFromString >> Maybe.withDefault config.sortBy >> ChangeSortBy >> ConfigChanged)
                ]
                (List.map (sortByOption config.sortBy) sortOptions)
            ]
        , checkbox "checkbox-show-job-posts" "Show job posts" config.showJobs (ChangeShowJobs >> ConfigChanged)
        , checkbox "checkbox-show-text-only-posts" "Show text only posts" config.showTextOnly (ChangeShowTextOnly >> ConfigChanged)
        ]


postsPerPageOption : Int -> Int -> Html Msg
postsPerPageOption current count =
    option
        [ value (String.fromInt count), selected (count == current) ]
        [ text (String.fromInt count) ]


sortByOption : SortBy -> SortBy -> Html Msg
sortByOption current sortBy =
    option
        [ value (sortToString sortBy), selected (sortBy == current) ]
        [ text (sortToString sortBy) ]


checkbox : String -> String -> Bool -> (Bool -> Msg) -> Html Msg
checkbox checkboxId description isChecked toMsg =
    label []
        [ input [ type_ "checkbox", id checkboxId, checked isChecked, onCheck toMsg ] []
        , text description
        ]

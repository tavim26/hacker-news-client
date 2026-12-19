module Model.PostsConfig exposing (Change(..), PostsConfig, SortBy(..), applyChanges, defaultConfig, filterPosts, sortFromString, sortOptions, sortToCompareFn, sortToString)

import Html.Attributes exposing (scope)
import Model.Post exposing (Post)
import Time


type SortBy
    = Score
    | Title
    | Posted
    | None


sortOptions : List SortBy
sortOptions =
    [ Score, Title, Posted, None ]


sortToString : SortBy -> String
sortToString sort =
    case sort of
        Score ->
            "Score"

        Title ->
            "Title"

        Posted ->
            "Posted"

        None ->
            "None"


{-|

    sortFromString "Score" --> Just Score

    sortFromString "Invalid" --> Nothing

    sortFromString "Title" --> Just Title

-}
sortFromString : String -> Maybe SortBy
sortFromString str =
    sortOptions
        |> List.filter (\sort -> sortToString sort == str)
        |> List.head


type Change
    = ChangePostsToShow Int
    | ChangeSortBy SortBy
    | ChangeShowJobs Bool
    | ChangeShowTextOnly Bool


applyChanges : Change -> PostsConfig -> PostsConfig
applyChanges change config =
    case change of
        ChangePostsToShow count ->
            { config | postsToShow = count }

        ChangeSortBy sortBy ->
            { config | sortBy = sortBy }

        ChangeShowJobs showJobs ->
            { config | showJobs = showJobs }

        ChangeShowTextOnly showTextOnly ->
            { config | showTextOnly = showTextOnly }


filterPosts : PostsConfig -> List Post -> List Post
filterPosts config posts =
    let
        isVisible post =
            (config.showTextOnly || post.url /= Nothing)
                && (config.showJobs || post.type_ /= "job")
    in
    posts
        |> List.filter isVisible
        |> List.take config.postsToShow
        |> List.sortWith (sortToCompareFn config.sortBy)

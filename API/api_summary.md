# API Integration Summary

## 1. GitHub User API

- API URL: https://api.github.com/users/NISHANTKAUSHIK25
- HTTP Method: GET
- Purpose: Retrieves public GitHub profile information.
- Data collected: Username, name, bio, followers, public repositories and profile links.
- Saved file: github_profile.json

## 2. JSONPlaceholder Posts API

- API URL: https://jsonplaceholder.typicode.com/posts
- HTTP Method: GET
- Purpose: Retrieves sample post data in JSON format.
- Data collected: userId, id, title and body.
- Total posts retrieved: 100
- Saved file: sample_posts.json

## 3. HTTP Status Codes

- HTTP 200: Request completed successfully.
- HTTP 404: Requested resource was not found.

## 4. jq Commands

- `jq length API/sample_posts.json` counts total posts.
- `jq '.[0]' API/sample_posts.json` displays the first post.
- `jq '.[0].title' API/sample_posts.json` displays its title.

## 5. Tools Used

- Ubuntu Linux
- curl
- jq
- GitHub REST API
- JSONPlaceholder API
- JSON

## 6. Conclusion

This task demonstrates retrieving data from REST APIs using HTTP GET requests, saving JSON responses and processing data using jq.

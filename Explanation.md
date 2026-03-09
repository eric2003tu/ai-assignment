# Explanation

## What was the bug?
`HttpClient.request` did not refresh the token when `oauth2Token` was a plain object (for example `{ accessToken, expiresAt }`) instead of an `OAuth2Token` instance.

## Why did it happen?
The refresh condition only handled two cases: missing token (`null`) or expired token when the value was specifically an `OAuth2Token`. A truthy plain object skipped refresh, and no `Authorization` header was set.

## Why does your fix actually solve it?
The condition now refreshes whenever the token is not an `OAuth2Token` instance, or when it is an expired `OAuth2Token`. This guarantees that API requests always end up with a valid `OAuth2Token`, so `Authorization` is consistently populated.

## What's one realistic case / edge case your tests still don't cover?
The tests do not currently cover a case where `opts.headers` already contains an `Authorization` value and the client must decide whether to overwrite or preserve it.

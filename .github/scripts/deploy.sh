#!/bin/bash
set -ev

echo $GPG_KEY_NAME | openssl aes-256-cbc -a -salt -pass pass:$TMP_SECRET
echo $GPG_PASSPHRASE | openssl aes-256-cbc -a -salt -pass pass:$TMP_SECRET

# Decrypt gpg key
openssl aes-256-cbc -K $GPG_KEY_NAME -pass "pass:${GPG_PASSPHRASE}" -in .github/codesigning.asc.enc -out .github/codesigning.asc -d -a
# Import gpg key
gpg --fast-import .github/codesigning.asc
# Deploy to Maven Central
# TODO: enable me again #mvn --settings .github/travis-settings.xml clean deploy -Prelease
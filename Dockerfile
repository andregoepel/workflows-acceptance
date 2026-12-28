FROM busybox:1.38.0@sha256:850f8d5ddea5167d5818f023fbbf809d9dcffc9d3c844e597e26b27b401ab7d5
COPY acceptance.txt /acceptance.txt
USER 1654:1654
CMD ["cat", "/acceptance.txt"]

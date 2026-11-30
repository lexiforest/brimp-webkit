include(Platform/Curl.cmake)
# Retain GLib's cache I/O on the GLib ports.
list(REMOVE_ITEM WebKit_SOURCES
    NetworkProcess/cache/NetworkCacheDataCurl.cpp
    NetworkProcess/cache/NetworkCacheIOChannelCurl.cpp
    UIProcess/WebsiteData/curl/WebsiteDataStoreCurl.cpp
    UIProcess/API/C/curl/WKWebsiteDataStoreRefCurl.cpp
)
list(APPEND WebKit_SOURCES UIProcess/WebsiteData/soup/WebsiteDataStoreSoup.cpp)
list(REMOVE_ITEM WebKit_PUBLIC_FRAMEWORK_HEADERS UIProcess/API/C/curl/WKWebsiteDataStoreRefCurl.h)


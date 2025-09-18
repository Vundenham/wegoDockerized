#!/bin/sh
if [ "$(awk -F= '/owm-api-key/ {print $2}' ~/.wegorc)" = "your_openweathermap_key" ]; then
    sed -i "s/^owm-api-key=.*/owm-api-key=$OWM_API_KEY/" ~/.wegorc
fi

if [ "$(awk -F= '/location/ {print $2}' ~/.wegorc)" = "your_location" ]; then
    sed -i "s/^location=.*/location=$LOCATION/" ~/.wegorc
fi

/app/wego
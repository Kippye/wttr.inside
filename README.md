These instructions are mostly for myself 🙃.

## Setup

### Locations

This setup uses a local file database instead of a geolocation service.
Create a `locations` directory and add JSON files for each location you use with this filename and content format:

`new york`

```json
{
  "latitude": 123.1234567,
  "longitude": -123.1234567,
  "timezone": "America/New_York",
  "address": "New York, New York, United States of America"
}
```

You can use the [OpenCage API](https://opencagedata.com/api) to get this data or set up a key to use it automatically.

### API keys

An API key for WorldWeatherOnline is required. Set it in `.env`:

```
WWO_KEY=some-api-key
```

More API keys and other variables can be added in `.env` and substituted in the configuration file via the `docker-entrypoint.sh` script.

### Configuration

Edit `config.yaml` and restart the container.

> TODO: Find and use / document more configuration options.

## Usage

```
docker compose up
```

The default port is 8002.

Logs will be in `/log`.

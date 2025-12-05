# Golf Score Tracker

A simple golf score tracking app built with React, TypeScript, and Capacitor.

## Features

- Track scores for 18 holes
- Front 9 and Back 9 score totals
- Customizable par values
- Clean, modern UI
- Works on web, iOS, and Android

## Tech Stack

- **React 18** - UI library
- **TypeScript** - Type safety
- **Vite** - Build tool
- **Capacitor** - Native mobile wrapper

## Development

### Install Dependencies

```bash
npm install
# or
bun install
```

### Run Development Server

```bash
npm run dev
```

Open http://localhost:3000 in your browser.

### Build for Production

```bash
npm run build
```

## Mobile App Setup (Capacitor)

### Add iOS Platform

```bash
npm run cap:add:ios
npm run cap:sync
npm run cap:open:ios
```

### Add Android Platform

```bash
npm run cap:add:android
npm run cap:sync
npm run cap:open:android
```

### Sync Changes

After making changes to your web app, sync them to native platforms:

```bash
npm run build
npm run cap:sync
```

## Building Mobile Apps

### iOS

1. Open Xcode: `npm run cap:open:ios`
2. Select your device or simulator
3. Click Run

### Android

1. Open Android Studio: `npm run cap:open:android`
2. Select your device or emulator
3. Click Run

## Project Structure

```
├── src/
│   ├── components/
│   │   ├── GolfScorecard.tsx
│   │   └── GolfScorecard.css
│   ├── App.tsx
│   ├── App.css
│   ├── main.tsx
│   └── index.css
├── index.html
├── vite.config.ts
├── capacitor.config.ts
└── package.json
```

## License

MIT

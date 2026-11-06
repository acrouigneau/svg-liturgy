module.exports = {
  plugins: [
    {
      name: 'preset-default',
      params: {
        overrides: {
          // LilyPond uses xlink:href for glyph references — never rename IDs
          cleanupIds: false,
          // Keep viewBox (needed for display)
          removeViewBox: false,
          // Don't strip attributes SVGO considers "unknown" or "default"
          // (our fill="currentColor" and font-family on root must survive)
          removeUnknownsAndDefaults: false,
          // 2 decimal places on all numbers
          cleanupNumericValues: {
            floatPrecision: 2,
          },
          // Convert rgba(100%,0%,0%,100%) → red, etc.
          convertColors: {
            currentColor: false,  // don't replace explicit colors with currentColor
          },
        },
      },
    },
  ],
};
